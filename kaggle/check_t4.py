import json
import subprocess
from pathlib import Path

import torch


def main():
    output = Path('/kaggle/working')
    output.mkdir(parents=True, exist_ok=True)
    hardware = subprocess.run(
        ['nvidia-smi', '--query-gpu=name,memory.total,driver_version', '--format=csv'],
        capture_output=True,
        text=True,
        check=False,
    )
    devices = []
    for index in range(torch.cuda.device_count()):
        device = torch.device('cuda', index)
        values = torch.arange(16, dtype=torch.float32, device=device).reshape(4, 4)
        product = values @ values.T
        devices.append({'index': index, 'name': torch.cuda.get_device_name(device),
                        'matmul_checksum': product.sum().item()})

    report = {'gpus': devices, 'torch': str(torch.__version__), 'cuda': torch.version.cuda,
              'nvidia_smi': hardware.stdout.strip() or hardware.stderr.strip()}
    serialized = json.dumps(report, indent=2)
    (output / 'gpu-check.json').write_text(serialized + '\n', encoding='utf-8')
    print(serialized)
    if not devices or any('T4' not in device['name'] for device in devices):
        raise RuntimeError('Expected at least one NVIDIA T4 and successful CUDA computation.')


if __name__ == '__main__':
    main()

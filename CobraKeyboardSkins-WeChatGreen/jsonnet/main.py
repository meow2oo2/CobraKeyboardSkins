import subprocess
import shutil
from pathlib import Path
import yaml


def reformat_yaml_file(file_path: Path):
    raw_text = file_path.read_text(encoding="utf-8")
    data = yaml.safe_load(raw_text)
    pretty = yaml.safe_dump(
        data,
        sort_keys=False,                          # a-z排序
        indent=2,                                 # 缩进空格数
        allow_unicode=True,                       # 中文不转义
        default_flow_style=False                  # 代码紧凑
    )
    file_path.write_text(pretty, encoding="utf-8")


def main():
    script_dir = Path(__file__).resolve().parent  # 转换绝对路径
    project_root = script_dir.parent              # 跳级到项目根
    entry = script_dir / "main.jsonnet"           # 指向jsonnet/
    output_dir = project_root                     # 输出到项目根

    # 等价命令：jsonnet -c -S -m . main.jsonnet
    cmd = [
        "jsonnet",
        "-c",
        "-S",
        "-m", str(output_dir),
        str(entry)
    ]

    # print(f"\n运行命令: {' '.join(cmd)}")
    print(f"\n✅ 运行命令: jsonnet -c -S -m . {entry.relative_to(project_root).as_posix()}")
    result = subprocess.run(cmd, shell=False, capture_output=True, text=True, encoding='utf-8')

    # 优化打印信息，将路径替换为 "."
    root_str = str(project_root)
    print("\n=== ⏰ 正在执行... ===")
    print(result.stdout.replace(root_str, "[已生成]：."))
    if result.stderr:
        print("\n=== ⚠️ 警告/错误！ ===")
        print(result.stderr.replace(root_str, "[未生成]：."))

    if result.returncode != 0:
        raise SystemExit(f"Jsonnet编译失败，返回码 {result.returncode}")  
    print("✅ jsonnet原始编译完成，开始格式化YAML文件...")

    # 遍历生成的yaml
    yaml_files = list(output_dir.glob("*/*.yaml"))
    for f in yaml_files:
        display_path = f.relative_to(output_dir)
        print(f"[格式化]：.\\{display_path}")
        reformat_yaml_file(f)

    print("\n🎉 全部执行完毕!")


if __name__ == "__main__":
    main()

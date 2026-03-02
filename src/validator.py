import subprocess
import platform
import os

def check_command(cmd: str) -> dict:
    try:
        result = subprocess.run(["which", cmd], capture_output=True, text=True)
        available = result.returncode == 0
        return {"command": cmd, "available": available, "path": result.stdout.strip() if available else None}
    except Exception:
        return {"command": cmd, "available": False, "path": None}

def check_system() -> dict:
    return {
        "os": platform.system(),
        "os_release": platform.release(),
        "python_version": platform.python_version(),
        "cpu_count": os.cpu_count(),
    }

def validate_environment(required_commands: list) -> dict:
    results = [check_command(cmd) for cmd in required_commands]
    missing = [r["command"] for r in results if not r["available"]]
    return {
        "system": check_system(),
        "commands": results,
        "missing": missing,
        "ready": len(missing) == 0
    }

if __name__ == "__main__":
    import json
    result = validate_environment(["python3", "git", "docker", "curl"])
    print(json.dumps(result, indent=2))
    print(f"\n{'✅ Ambiente pronto!' if result['ready'] else f'❌ Faltando: {result[chr(109)+chr(105)+chr(115)+chr(115)+chr(105)+chr(110)+chr(103)]}'}")

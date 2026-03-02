import sys, os
sys.path.insert(0, os.path.join(os.path.dirname(__file__), "../src"))
from validator import check_command, check_system, validate_environment

def test_python3_available():
    result = check_command("python3")
    assert result["available"] == True

def test_nonexistent_command():
    result = check_command("nonexistent_cmd_xyz")
    assert result["available"] == False
    assert result["path"] is None

def test_check_system_has_keys():
    s = check_system()
    assert "os" in s and "python_version" in s and "cpu_count" in s

def test_validate_environment_ready_with_python():
    result = validate_environment(["python3"])
    assert result["ready"] == True

def test_validate_environment_not_ready_with_fake():
    result = validate_environment(["python3", "fake_tool_xyz"])
    assert result["ready"] == False
    assert "fake_tool_xyz" in result["missing"]

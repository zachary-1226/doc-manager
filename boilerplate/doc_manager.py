#!/usr/bin/env python
import os
import sys

if __name__ == '__main__':
    os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'boilerplate.settings')
    try:
        from django.core.management import execute_from_command_line
    except ImportError as exc:
        raise ImportError(
            "Couldn't import Django. Are you sure it's installed and "
            "available on your PYTHONPATH environment variable? Did you "
            "forget to activate a virtual environment?"
        ) from exc
    
    # 终端输出本地化
    if len(sys.argv) > 1 and sys.argv[1] == 'runserver':
        print("\n==================================================")
        print("Zachary 的本地服务已启动，一切正常...")
        print("==================================================\n")

    execute_from_command_line(sys.argv)

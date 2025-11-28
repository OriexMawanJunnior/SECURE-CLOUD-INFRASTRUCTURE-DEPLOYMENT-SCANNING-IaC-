import subprocess
import sys

def run_security_scan():
    print("Starting Infrastructure Security Scan using Checkov...")
    print("Target: Current Directory (Terraform files)")
    print("-" * 50)

    try:
        # Menjalankan perintah checkov melalui Python
        # --compact: hasil output lebih ringkas
        # --framework: hanya scan file terraform
        command = ["checkov", "-d", ".", "--framework", "terraform", "--compact"]
        
        result = subprocess.run(command, capture_output=True, text=True)
        
        # Menampilkan output
        print(result.stdout)
        
        if result.returncode == 0:
            print("-" * 50)
            print("✅ SECURITY CHECK PASSED: No critical misconfigurations found.")
        else:
            print("-" * 50)
            print("⚠️  SECURITY CHECK FAILED: Issues found. Please review the report above.")
            
    except FileNotFoundError:
        print("❌ Error: Checkov is not installed. Run 'pip install checkov' first.")

if __name__ == "__main__":
    run_security_scan()
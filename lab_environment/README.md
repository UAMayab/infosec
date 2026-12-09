# Create/Update your Lab Environment

> **Cybersecurity – Spring 2027 · Anáhuac Mayab University**
> You build this environment **once, in Week 1**, and use it for the whole semester: labs, workshops, the capstone labs and the exams all run inside it.

> ⚠️ **Status: draft.** The environment files (the `Vagrantfile` and the setup scripts) will be published in this folder before Week 1. The requirements below are what you need to get ready **now**.

---

## 1. What you are building

A small, **isolated** virtual network that runs on your own computer:

- **Your attacker workstation:** a **Kali Linux** virtual machine with a desktop. This is where you work all semester: terminal first, plus GUI tools such as the browser, Burp Suite, Caido and Wireshark.
- **A target organization:** a few virtual machines and services that make up a small company network. You will discover them yourself during the labs (recon is part of the job), so they are not described here.

Everything lives on private virtual networks inside your computer. **Nothing you attack ever leaves your machine**, and nothing in the lab can reach your home or campus network.

> 🎩 **Ethics first.** You are authorized to attack **only** the machines in this environment. The same commands pointed at any other network (your neighbor's Wi-Fi, the campus network, a website) are illegal without written permission. Stay inside the lab.

---

## 2. Host requirements

| Item | Minimum |
|---|---|
| **Operating system** | **Ubuntu Linux (LTS)** or **Kali Linux**, installed on the computer itself (not inside another virtual machine) |
| **CPU** | 64-bit x86 (Intel or AMD), 4 cores or more, with **virtualization (VT-x / AMD-V) enabled** in the BIOS/UEFI |
| **RAM** | **16 GB** |
| **Free disk** | **80 GB on an SSD** |
| **Internet** | A good connection for the first build (it downloads several GB) |

> Apple Silicon (M1–M4) Macs and ARM computers are **not supported**. If your computer does not meet these requirements, talk to me in Week 1. Do not wait until the first lab.

---

## 3. Software to install

| Software | Version |
|---|---|
| **VirtualBox** | current 7.x, from the official VirtualBox site (not the distro's older package) |
| **Vagrant** | current 2.4.x, from the official HashiCorp repository |
| **git** | any recent version |

### Check before Week 1
```bash
# 1. Virtualization is enabled (the number should be greater than 0)
egrep -c '(vmx|svm)' /proc/cpuinfo

# 2. RAM and free disk
free -h
df -h ~

# 3. The tools are installed
VBoxManage --version
vagrant --version
git --version
```

### Common problems
- **Secure Boot is on:** VirtualBox's kernel modules won't load until you enroll its signing key (MOK) at boot or turn Secure Boot off. This is the #1 setup issue.
- **Another hypervisor holds the CPU:** if KVM modules are loaded, VirtualBox may refuse to start VMs. Unload them (`sudo modprobe -r kvm_intel kvm` or `kvm_amd`) or stop the program that uses them.
- **Virtualization disabled:** turn on Intel VT-x / AMD-V (sometimes called "SVM Mode") in the BIOS/UEFI.

---

## 4. Create your environment (Week 1)

> The commands below show the workflow. They will work once the environment files are published in this folder.

```bash
# Get the course repository
git clone https://github.com/UAMayab/infosec.git
cd infosec/lab_environment

# Build the whole environment (the first time takes a while)
vagrant up

# Check that every machine and service is up
vagrant ssh attacker -c "labctl check"
```

- The **Kali desktop** opens in its own window. Log in and **change the default password right away**.
- Once `labctl check` is all ✅, save a clean baseline of your environment:
  ```bash
  vagrant snapshot save baseline
  ```
- You will receive your **personal lab seed** through **Brightspace**. Keep it private: your lab tokens depend on it, and sharing it is treated as sharing your work.

---

## 5. Update your environment (before each lab)

New labs are added to the **same** environment. You never build new virtual machines during the semester.

```bash
cd infosec
git pull                                   # get the latest lab files
cd lab_environment
vagrant provision --provision-with lab-XX  # deploy the lab (XX = lab number from the lab sheet)
                                           # it asks for the lab key, posted on Brightspace when the lab opens
vagrant ssh attacker -c "labctl check"     # confirm everything is up
```

- **Kali updates:** keep your Kali workstation up to date as usual (`sudo apt update && sudo apt full-upgrade`).
- **Starting over:** if you break something and want a clean environment (and before each midterm), restore the baseline:
  ```bash
  vagrant snapshot restore baseline
  ```

---

## 6. Daily use

| To | Run (from `lab_environment/`) |
|---|---|
| Start the environment | `vagrant up` |
| Stop it (keeps everything) | `vagrant halt` |
| See what is running | `vagrant status` |
| Open a terminal on a machine | `vagrant ssh <name>` |
| Check health | `vagrant ssh attacker -c "labctl check"` |

**Save disk space:** don't take extra snapshots (keep just `baseline`), delete big captures and cracking tables when a lab is over, and run `vagrant box prune` to remove old boxes from previous courses.

---

## 7. Need help?

Send a screenshot of `labctl check` and the exact error message. "It doesn't work" can't be debugged, and a screenshot usually can.

# Create/Update your Lab Environment

> **Cybersecurity – Spring 2027 · Anáhuac Mayab University**
> You build this environment **once, in Week 1**, and use it for the whole semester: labs, workshops, the capstone labs and the exams all run inside it.

---

## 1. What you are building

A small, **isolated** virtual network that runs on your own computer:

- **Your attacker workstation:** a **Kali Linux** virtual machine with a desktop. This is where you work all semester: terminal first, plus GUI tools such as the browser, Burp Suite, Caido and Wireshark.
- **A target organization:** a few virtual machines and services that make up a small company network. You will discover them yourself during the labs (recon is part of the job), so they are not described here.

Everything lives on private virtual networks inside your computer. **Nobody on your home or campus network can reach the lab**, and every target you attack is inside your machine. The lab machines *can* open connections to the outside, because they need the Internet to install software. So check the address before you press Enter: attack only the addresses that each lab authorizes.

> 🎩 **Ethics first.** You are authorized to attack **only** the machines in this environment. The same commands pointed at any other network (your neighbor's Wi-Fi, the campus network, a website) are illegal without written permission. Stay inside the lab.

---

## 2. Host requirements

| Item | Minimum |
|---|---|
| **Operating system** | **Ubuntu Linux (LTS)** or **Kali Linux**, installed on the computer itself (not inside another virtual machine) |
| **CPU** | 64-bit x86 (Intel or AMD), 4 cores or more, with **virtualization (VT-x / AMD-V) enabled** in the BIOS/UEFI |
| **RAM** | **16 GB** |
| **Free disk** | **80 GB on an SSD** |
| **Internet** | A fast, stable connection for the first build: it downloads about **17 GB** (the Kali image alone is 15 GB) and can take an hour or more. Start it on campus Wi-Fi or another fast connection. **Several labs also need internet from inside Kali** (public research in Weeks 1-2, tool downloads), so keep the computer online while you work. |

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

```bash
# Get the course repository
git clone https://github.com/UAMayab/infosec.git
cd infosec/lab_environment

# Store the base key (posted on Brightspace). You do this only once; the key is hidden as you type.
./lab setup

# Build the whole environment (the first time takes a while: it downloads about 17 GB)
vagrant up
```

> 🔒 The definition of the environment (the machines, networks and setup scripts) is **encrypted** in `base.enc` and is opened in memory by `vagrant`. This is on purpose: discovering the network is part of the course, so there is nothing to read in this folder. If a `vagrant` command says the key is missing or wrong, run `./lab setup` again.

The **Kali desktop** opens in its own window. Log in as user `vagrant` with password `vagrant`. Then, **inside Kali**, open a terminal and:

1. **Register your environment.** You will receive your **personal lab seed** through **Brightspace** (together with how to write your student ID). Keep the seed private: your lab tokens depend on it, and sharing it is treated as sharing your work.
   ```bash
   labctl register
   ```
2. **Check that everything works:**
   ```bash
   labctl check
   ```
   Every line should be ✅. If not, take a screenshot of the table and ask for help (section 7).
3. **Get the course files inside Kali too.** Your host and Kali are separate computers, and the lab sheets copy the report templates from `~/infosec` in Kali:
   ```bash
   git clone https://github.com/UAMayab/infosec.git ~/infosec
   ```
4. **Set Kali's clock to Mérida time.** Kali starts with another time zone, and each engagement has a schedule that you must respect:
   ```bash
   sudo timedatectl set-timezone America/Merida
   date                    # should show the same time as your watch
   ```
5. **Save a clean baseline** (on your **host** computer, in `lab_environment/`). Do steps 1 to 4 *first*, so that restoring the baseline keeps your registration, the course files and the time zone:
   ```bash
   vagrant snapshot save baseline
   ```

---

## 5. Deploy each lab

New labs are added to the **same** environment. You never build new virtual machines during the semester. Each lab sheet tells you the pack name (for example `lab00`).

On your **host** computer (not inside Kali):
```bash
cd infosec
git pull                      # get the latest lab files
cd lab_environment
./lab deploy lab00            # asks for the lab key, posted on Brightspace when the lab opens
./lab check                   # same health table as `labctl check`, without leaving the host
```

- The key is hidden as you type. Dashes, spaces and capital letters don't matter. If it says the key is wrong, check for typos.
- **Kali updates:** keep your Kali workstation up to date as usual (`sudo apt update && sudo apt full-upgrade`).
- **Starting over:** if you break something and want a clean environment (and before each midterm), go back to your baseline and deploy your labs again.

  > ⚠️ **Restoring the baseline erases your work inside Kali.** A snapshot is like a saved game: loading it takes *every* machine back to the moment you saved it. Everything you made in Kali since then is gone, including reports, screenshots and session logs, and there is no undo. **Copy your work to your host first.**

  Run these steps on your **host**, in `lab_environment/`, with Kali running:
  ```bash
  # 1. Copy all your lab folders (lab00, lab01, ...) from Kali into one file on your host
  vagrant ssh attacker --no-tty -c 'tar czf - lab*' > ~/kali-backup.tgz

  # 2. Look inside the copy. STOP if your report and logs are not in the list
  tar tzf ~/kali-backup.tgz

  # 3. Go back to the baseline (this erases your newer work inside Kali)
  vagrant snapshot restore baseline

  # 4. Put your lab folders back into Kali
  vagrant ssh attacker --no-tty -c 'tar xzf -' < ~/kali-backup.tgz

  # 5. Deploy the labs again, IN ORDER, from lab00 to the lab you are working on. Example for Lab 02:
  ./lab deploy lab00
  ./lab deploy lab01
  ./lab deploy lab02
  ./lab check
  ```
  **Why all of them?** The baseline has no labs in it, so restoring it removes every lab you deployed, and each lab builds on earlier ones (Lab 02, for example, uses the web server that Lab 0 installs). You need each lab's key again; they are still on Brightspace. **Stop at the lab you are working on:** a later lab changes the machines, and your results would no longer match the lab sheet.

  `tar` packs many files into one: `c` creates a package, `t` lists what is in it, and `x` extracts it. Step 1 only copies folders in your Kali home folder whose names start with `lab`. If you saved work anywhere else, such as the Desktop, move it into your lab folder first.

  Before a midterm, skip steps 4 and 5 so that you start clean, and follow the exam instructions. Keep `kali-backup.tgz` on your host until your grades are posted.

---

## 6. Daily use

| To | Run (from `lab_environment/`) |
|---|---|
| Start the environment | `vagrant up` |
| Stop it (keeps everything) | `vagrant halt` |
| See what is running | `vagrant status` |
| Open a terminal on a machine | `vagrant ssh <name>` |
| Check health | `./lab check` |

**Save disk space:** don't take extra snapshots (keep just `baseline`), delete big captures and cracking tables when a lab is over, and run `vagrant box prune` to remove old boxes from previous courses.

---

## 7. Need help?

**`vagrant up` stopped with an error?** The usual cause is a download that failed, for example on Wi-Fi that shows a sign-in page. Open a browser on your host and make sure you are signed in to the network. Then finish the setup of the machine that failed. Its name is at the start of the error lines (`gateway`, `server`, `client` or `attacker`, which is Kali):
```bash
vagrant provision attacker    # the machine that failed
vagrant up                    # creates any machine that is still missing
```
Running only `vagrant up` again is **not enough**: Vagrant skips the setup of a machine that already exists, even if that setup failed.

**Something else?** Send a screenshot of `labctl check` and the exact error message. "It doesn't work" can't be debugged, and a screenshot usually can.

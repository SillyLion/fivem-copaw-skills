# 发布到 GitHub 指南

## 📋 准备工作

1. **创建 GitHub 账号**（如果还没有）
   - 访问 https://github.com/signup

2. **安装 Git**（如果还没有）
   ```bash
   # Windows
   winget install Git.Git
   
   # 或下载安装包
   # https://git-scm.com/download/win
   ```

3. **配置 Git**
   ```bash
   git config --global user.name "Your Name"
   git config --global user.email "your.email@example.com"
   ```

---

## 🚀 发布步骤

### 步骤 1: 在 GitHub 上创建仓库

1. 登录 GitHub
2. 点击右上角 "+" → "New repository"
3. 填写信息：
   - Repository name: `fivem-copaw-skills`
   - Description: `FiveM server operations and development skills for CoPaw`
   - Public（公开）
   - 不要勾选 "Initialize this repository with a README"
4. 点击 "Create repository"

### 步骤 2: 初始化本地仓库

```bash
cd d:/CoPaw/fivem_skills

# 初始化 Git 仓库
git init

# 添加所有文件
git add .

# 提交
git commit -m "Initial commit: FiveM CoPaw Skills v1.0.0"

# 设置主分支名称
git branch -M main
```

### 步骤 3: 连接到 GitHub 并推送

```bash
# 添加远程仓库（替换 YOUR_USERNAME 为你的 GitHub 用户名）
git remote add origin https://github.com/YOUR_USERNAME/fivem-copaw-skills.git

# 推送到 GitHub
git push -u origin main
```

如果需要输入凭据，使用 GitHub Personal Access Token：
1. GitHub → Settings → Developer settings → Personal access tokens → Tokens (classic)
2. Generate new token
3. 勾选 `repo` 权限
4. 复制 token 并在推送时使用（作为密码）

---

## 📥 导入到 CoPaw

发布成功后，使用以下命令导入：

```bash
cd d:/CoPaw/venv/Scripts

# 导入整个技能包
./copaw.exe skills import https://github.com/YOUR_USERNAME/fivem-copaw-skills

# 或导入单个技能
./copaw.exe skills import https://github.com/YOUR_USERNAME/fivem-copaw-skills/tree/main/security/security_audit.json
```

---

## 🔄 更新技能包

当你修改技能后，推送更新：

```bash
cd d:/CoPaw/fivem_skills

# 查看修改
git status

# 添加修改的文件
git add .

# 提交
git commit -m "Update: 描述你的修改"

# 推送
git push
```

---

## ✅ 验证发布

1. 访问你的仓库页面：`https://github.com/YOUR_USERNAME/fivem-copaw-skills`
2. 确认所有文件都已上传
3. 测试导入命令是否工作

---

## 🆘 常见问题

### Q: 推送时提示 "Permission denied"
**A**: 使用 Personal Access Token 而不是密码

### Q: 如何删除远程仓库重新开始？
**A**: 
```bash
git remote remove origin
# 然后重新添加
git remote add origin https://github.com/YOUR_USERNAME/fivem-copaw-skills.git
```

### Q: 如何查看当前远程仓库地址？
**A**: 
```bash
git remote -v
```

---

## 📝 发布检查清单

- [ ] GitHub 仓库已创建
- [ ] 本地仓库已初始化
- [ ] 所有文件已提交
- [ ] 已推送到 GitHub
- [ ] 仓库页面可以访问
- [ ] CoPaw 可以成功导入技能
- [ ] README_GITHUB.md 已重命名为 README.md

---

**提示**: 发布后，将 `README_GITHUB.md` 重命名为 `README.md`，这样 GitHub 会自动显示它作为仓库首页。

```bash
cd d:/CoPaw/fivem_skills
mv README_GITHUB.md README.md
git add README.md
git commit -m "Rename README for GitHub"
git push
```

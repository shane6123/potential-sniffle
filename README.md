# 📚 Master Documentation

This file aggregates all documentation and cheat sheets in one place.

## 📂 Project Structure

```bash
.
   |-- .git
   |   |-- hooks
   |   |-- info
   |   |-- logs
   |   |   |-- refs
   |   |   |   |-- heads
   |   |   |   |-- remotes
   |   |   |   |   |-- origin
   |   |-- objects
   |   |   |-- 03
   |   |   |-- 1e
   |   |   |-- 29
   |   |   |-- 2b
   |   |   |-- 3b
   |   |   |-- 44
   |   |   |-- 45
   |   |   |-- 51
   |   |   |-- 56
   |   |   |-- 57
   |   |   |-- 62
   |   |   |-- 68
   |   |   |-- a1
   |   |   |-- aa
   |   |   |-- b0
   |   |   |-- b8
   |   |   |-- bc
   |   |   |-- be
   |   |   |-- c7
   |   |   |-- ce
   |   |   |-- cf
   |   |   |-- d4
   |   |   |-- d7
   |   |   |-- dd
   |   |   |-- e0
   |   |   |-- e7
   |   |   |-- eb
   |   |   |-- info
   |   |   |-- pack
   |   |-- refs
   |   |   |-- heads
   |   |   |-- remotes
   |   |   |   |-- origin
   |   |   |-- tags
   |-- career-roadmap
   |-- cheatsheets
   |-- code-snippets
   |   |-- mongodb
   |   |-- nextjs
   |   |-- nodejs
   |   |-- postgres
   |   |-- python
   |   |-- react
   |   |-- typescript
   |-- notes
   |   |-- general
   |   |-- interview-prep
   |   |-- system-design
   |-- project-ideas
   |-- resources
```

## 📑 Table of Contents

1. [AI-Proof Roadmap (2025–2027)](./career-roadmap/ai-proof-roadmap-2025-2027.md)
2. [Git Commands Cheatsheet](./cheatsheets/git-commands.md)
3. [Express Security Headers](./code-snippets/nodejs/express-security-headers.md)
4. [useEffect Cheatsheet](./code-snippets/react/useEffect-cheatsheet.md)
5. [React Interview Questions](./notes/interview-prep/react-questions.md)
6. [Scalable Next.js Structure](./notes/system-design/scalable-nextjs.md)
7. [Micro CRM for Instagram/WhatsApp Sellers](./project-ideas/crm-microservice.md)
8. [📚 ChatGPT Knowledge Base](./README.md)
9. [Best MySQL Tools](./resources/mysql-tools.md)

## 📖 Detailed Content

---

### 📘 AI-Proof Roadmap (2025–2027)

# AI-Proof Roadmap (2025–2027)

- Strengthen MERN expertise
- Add AI/ML basics
- Focus on real-world SaaS product building

---

### 📘 Git Commands Cheatsheet

# Git Commands Cheatsheet

- `git init`
- `git add .`
- `git commit -m "message"`
- `git push origin main`

---

### 📘 Express Security Headers

# Express Security Headers

- Use Helmet for secure HTTP headers:
```js
import helmet from "helmet";
app.use(helmet());
```

---

### 📘 useEffect Cheatsheet

# useEffect Cheatsheet

- Runs after render.
- Dependencies array [] controls when it fires.

Example:
```js
useEffect(() => {
  console.log('Mounted');
  return () => console.log('Cleanup');
}, []);
```

---

### 📘 React Interview Questions

# React Interview Questions

- Difference between React 18 concurrent rendering vs previous versions
- Explain React Fiber

---

### 📘 Scalable Next.js Structure

# Scalable Next.js Structure

- Use modular folder structure
- Separate API routes
- Shared utils

---

### 📘 Micro CRM for Instagram/WhatsApp Sellers

# Micro CRM for Instagram/WhatsApp Sellers

- Contact management
- Order tracking
- Quick replies

---

### 📘 📚 ChatGPT Knowledge Base

# 📚 ChatGPT Knowledge Base

Personal knowledge base for saving important things from ChatGPT chats.

---

```mermaid
graph TD
  A[ChatGPT KB] --> B[Code Snippets]
  B --> C[React: useEffect]
  B --> D[Node: Express Security]
  A --> E[Project Ideas]
  A --> F[Career Roadmap]
  A --> G[Resources]
  A --> H[Notes]
  A --> I[Cheatsheets]
```

---


## 📑 Table of Contents
- [📚 ChatGPT Knowledge Base](#-chatgpt-knowledge-base)
  - [📑 Table of Contents](#-table-of-contents)
  - [📂 Code Snippets](#-code-snippets)
  - [💡 Project Ideas](#-project-ideas)
  - [🚀 Career Roadmap](#-career-roadmap)
  - [🛠 Resources](#-resources)
  - [📝 Notes](#-notes)
  - [📌 Cheatsheets](#-cheatsheets)

---

## 📂 Code Snippets
Snippets organized by language/framework.

- [React Snippets](code-snippets/react/)
- [Node.js Snippets](code-snippets/nodejs/)

---

## 💡 Project Ideas
- [Micro CRM](project-ideas/crm-microservice.md)

---

## 🚀 Career Roadmap
- [AI-Proof Roadmap (2025–2027)](career-roadmap/ai-proof-roadmap-2025-2027.md)

---

## 🛠 Resources
- [MySQL Tools](resources/mysql-tools.md)

---

## 📝 Notes
- [React Interview Prep](notes/interview-prep/react-questions.md)
- [System Design: Next.js Structure](notes/system-design/scalable-nextjs.md)

---

## 📌 Cheatsheets
- [Git Commands](cheatsheets/git-commands.md)

---

### 📘 Best MySQL Tools

# Best MySQL Tools
- MySQL Workbench
- TablePlus
- DBeaver


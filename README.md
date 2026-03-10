# 萌宠美容 - 宠物美容服务着陆页

一个风格活泼亲和的宠物美容服务着陆页，包含预约功能。

## 功能特点

- 🎨 蓝色主色调 + 暖黄色辅助色 + 紫色强调色
- 📱 响应式设计，适配手机、平板、电脑
- 🐾 活泼可爱的宠物主题设计
- 📅 预约表单和模态框
- ✨ 平滑滚动和动画效果

## 项目结构

```
pet-grooming/
├── index.html          # 主页面
├── css/
│   └── style.css       # 样式文件
├── js/
│   └── script.js       # 交互脚本
├── images/             # 图片资源（可选）
└── assets/             # 图标、字体等资源
```

## 使用方法

### 本地预览

1. 打开 `index.html` 文件直接在浏览器中查看
2. 或者使用本地服务器：
   ```bash
   cd /Users/yanfa/opencode-runoob-test/pet-grooming
   python -m http.server 8000
   ```
   然后在浏览器访问 `http://localhost:8000`

### 部署到线上

可以将整个文件夹上传到任何静态网站托管服务，如：
- GitHub Pages
- Netlify
- Vercel
- 阿里云/腾讯云静态网站服务

## 主要页面区域

1. **导航栏** - 固定顶部，包含 Logo、菜单和预约按钮
2. **英雄区域** - 欢迎标语和主要 CTA 按钮
3. **服务项目** - 6 个服务项目卡片展示
4. **关于我们** - 业务介绍和特色说明
5. **客户评价** - 客户反馈展示
6. **预约区域** - 联系信息和预约表单
7. **页脚** - 版权信息和链接

## 颜色方案

- 主色调：蓝色 `#4A90E2`
- 辅助色：暖黄色 `#FFD700`
- 强调色：紫色 `#9B59B6`
- 背景色：浅米色 `#F5F5DC`

## 自定义修改

### 修改颜色

在 `css/style.css` 中修改对应的颜色变量：

```css
/* 主色调蓝色 */
.navbar { background-color: #4A90E2; }

/* 暖黄色 */
.reservation-btn { background-color: #FFD700; }

/* 紫色强调色 */
.cta-btn { background-color: #9B59B6; }
```

### 修改服务项目

在 `index.html` 中找到服务项目区域，修改服务卡片内容：

```html
<div class="service-card">
    <div class="service-icon">🛁</div>
    <h3>专业洗澡</h3>
    <p>使用温和宠物专用洗护产品</p>
    <span class="price">¥99起</span>
</div>
```

### 修改预约表单字段

在 `index.html` 中找到预约表单区域，添加或修改表单字段。

## 技术栈

- HTML5
- CSS3 (Flexbox, Grid, Animation)
- JavaScript (ES6+)
- Google Fonts (Noto Sans SC)

## 浏览器兼容性

- Chrome 60+
- Firefox 55+
- Safari 12+
- Edge 79+

## 许可证

MIT License

## 联系方式

如有问题或建议，请联系我们：
- 邮箱：service@pengchong.com
- 电话：010-12345678

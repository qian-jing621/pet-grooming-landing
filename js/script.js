// 预约模态框功能
function openReservationModal() {
    document.getElementById('reservationModal').style.display = 'flex';
    document.body.style.overflow = 'hidden';
}

function closeReservationModal() {
    document.getElementById('reservationModal').style.display = 'none';
    document.body.style.overflow = 'auto';
}

// 点击模态框外部关闭
window.onclick = function(event) {
    const modal = document.getElementById('reservationModal');
    if (event.target === modal) {
        closeReservationModal();
    }
}

// 表单提交处理
document.getElementById('reservationForm').addEventListener('submit', function(e) {
    e.preventDefault();
    submitReservation(this);
});

document.getElementById('modalReservationForm').addEventListener('submit', function(e) {
    e.preventDefault();
    submitReservation(this);
});

function submitReservation(form) {
    const formData = new FormData(form);
    const data = Object.fromEntries(formData);

    // 简单验证
    if (!data.name || !data.phone) {
        alert('请填写完整的预约信息！');
        return;
    }

    // 模拟提交成功
    alert(`预约成功！\n\n姓名：${data.name}\n电话：${data.phone}\n宠物类型：${getPetTypeText(data['pet-type'])}\n\n我们将尽快与您联系确认预约时间！`);

    // 关闭模态框（如果是模态框表单）
    if (form.id === 'modalReservationForm') {
        closeReservationModal();
    }

    // 重置表单
    form.reset();
}

function getPetTypeText(type) {
    const types = {
        'dog': '狗狗',
        'cat': '猫咪',
        'other': '其他'
    };
    return types[type] || type;
}

// 平滑滚动
document.querySelectorAll('a[href^="#"]').forEach(anchor => {
    anchor.addEventListener('click', function(e) {
        e.preventDefault();
        const target = document.querySelector(this.getAttribute('href'));
        if (target) {
            target.scrollIntoView({
                behavior: 'smooth',
                block: 'start'
            });
        }
    });
});

// 滚动动画
function handleScrollAnimation() {
    const elements = document.querySelectorAll('.service-card, .testimonial-card, .about-content');
    
    elements.forEach(element => {
        const elementTop = element.getBoundingClientRect().top;
        const elementBottom = element.getBoundingClientRect().bottom;
        
        if (elementTop < window.innerHeight && elementBottom > 0) {
            element.classList.add('visible');
        }
    });
}

// 添加滚动事件监听
window.addEventListener('scroll', handleScrollAnimation);
window.addEventListener('load', handleScrollAnimation);

// 导航栏滚动效果
window.addEventListener('scroll', function() {
    const navbar = document.querySelector('.navbar');
    if (window.scrollY > 50) {
        navbar.style.backgroundColor = 'rgba(74, 144, 226, 0.95)';
    } else {
        navbar.style.backgroundColor = '#4A90E2';
    }
});

// 设置最小日期为今天
document.addEventListener('DOMContentLoaded', function() {
    const dateInput = document.getElementById('date');
    if (dateInput) {
        const today = new Date().toISOString().split('T')[0];
        dateInput.setAttribute('min', today);
    }
});

// 添加动画类到滚动元素
document.addEventListener('DOMContentLoaded', function() {
    const animatedElements = document.querySelectorAll('.service-card, .testimonial-card');
    animatedElements.forEach(el => {
        el.classList.add('scroll-animate');
    });
});

// 键盘事件 - ESC关闭模态框
document.addEventListener('keydown', function(e) {
    if (e.key === 'Escape') {
        closeReservationModal();
    }
});

console.log('🐾 萌宠美容网站已加载完成！');

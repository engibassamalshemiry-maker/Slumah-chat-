# استخدم Node.js 18 الإصدار الرسمي
FROM node:18-alpine

# تعيين مجلد العمل
WORKDIR /app

# نسخ ملفات package.json
COPY package*.json ./

# تثبيت الحزم
RUN npm ci --only=production

# نسخ باقي الملفات
COPY . .

# بناء التطبيق
RUN npm run build

# تعيين متغير البيئة
ENV NODE_ENV=production

# كشف منفذ التطبيق
EXPOSE 5000

# تشغيل التطبيق
CMD ["npm", "run", "start"]
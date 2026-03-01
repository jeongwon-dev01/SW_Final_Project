# Node.js 20 LTS 기반 이미지
FROM node:20-alpine

# 앱 작업 디렉토리 설정
WORKDIR /app

# 패키지 파일 복사 후 의존성 설치 (레이어 캐시 활용)
COPY package*.json ./
RUN npm install --omit=dev

# 소스 파일 전체 복사
COPY . .

# 앱 포트 노출
EXPOSE 8080

# 서버 실행
CMD ["node", "chat.js"]

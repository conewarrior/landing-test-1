import type { Metadata } from 'next'
import '@design-geniefy/ui/tokens.css'
import './globals.css'

export const metadata: Metadata = {
  title: 'Geniefy Design System - 조직 공용 디자인 시스템',
  description: '토큰 기반 설계, AI 협업 최적화, 자동화 배포가 적용된 React 컴포넌트 라이브러리',
  openGraph: {
    title: 'Geniefy Design System',
    description: '토큰 기반 설계, AI 협업 최적화, 자동화 배포가 적용된 React 컴포넌트 라이브러리',
    images: ['/og-image.png'],
  },
}

export default function RootLayout({
  children,
}: {
  children: React.ReactNode
}) {
  return (
    <html lang="ko">
      <body>{children}</body>
    </html>
  )
}

import { Component } from 'react';

/**
 * Chặn lỗi runtime ở cấp ứng dụng để một lỗi cục bộ (ví dụ WebGL/3D bị
 * mất ngữ cảnh) không làm cả trang trắng màn hình.
 */
export default class ErrorBoundary extends Component {
  constructor(props) {
    super(props);
    this.state = { error: null };
  }

  static getDerivedStateFromError(error) {
    return { error };
  }

  componentDidCatch(error, info) {
    console.error('[App] Lỗi giao diện:', error, info?.componentStack);
  }

  handleReload = () => {
    this.setState({ error: null });
    window.location.reload();
  };

  render() {
    const { error } = this.state;
    if (!error) return this.props.children;
    if (this.props.fallback) return this.props.fallback;

    return (
      <div
        style={{
          minHeight: '100vh',
          display: 'grid',
          placeItems: 'center',
          padding: '24px',
          background: '#fbf6f0',
          color: '#1f2937',
          fontFamily: 'system-ui, sans-serif',
          textAlign: 'center',
        }}
      >
        <div>
          <h1 style={{ fontSize: '1.4rem', marginBottom: '8px' }}>
            Đã xảy ra lỗi khi hiển thị trang
          </h1>
          <p style={{ color: '#6b7280', marginBottom: '16px' }}>
            Hãy tải lại trang. Nếu lỗi tiếp diễn, bạn thử xoá dữ liệu trang web
            (localStorage) của localhost:8081 rồi đăng nhập lại.
          </p>
          <button
            type="button"
            onClick={this.handleReload}
            style={{
              padding: '10px 20px',
              borderRadius: '999px',
              border: 'none',
              background: '#e8590c',
              color: '#fff',
              fontWeight: 600,
              cursor: 'pointer',
            }}
          >
            Tải lại trang
          </button>
        </div>
      </div>
    );
  }
}

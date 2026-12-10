import { BrowserRouter } from 'react-router-dom';
import AppProvider from './providers/AppProvider';
import AppRouter from './router/index.jsx';
import ErrorBoundary from './ErrorBoundary';

export default function App() {
  return (
    <ErrorBoundary>
      <BrowserRouter>
        <AppProvider>
          <AppRouter />
        </AppProvider>
      </BrowserRouter>
    </ErrorBoundary>
  );
}

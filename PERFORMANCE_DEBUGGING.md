# Performance Debugging Guide

This guide explains how to debug performance issues in the Gym Orbit Admin app using VS Code launch configurations.

## 🚀 Quick Start

1. **Open VS Code** in the project directory
2. **Go to Run and Debug** (Ctrl+Shift+D / Cmd+Shift+D)
3. **Select a Profile configuration** from the dropdown
4. **Press F5** or click the green play button

## 📋 Available Launch Configurations

### 🚀 Flutter (Profile) - **Recommended for Performance Testing**
- **Mode**: Profile mode (optimized like release, but with profiling)
- **Device**: Auto-detects first available device
- **Use Case**: General performance testing and optimization
- **Performance**: ~95% of release performance with profiling enabled

### 📱 Flutter (Profile iOS)
- **Mode**: Profile mode
- **Device**: Your connected iPhone
- **Use Case**: Testing on real iOS device
- **Best for**: Real-world performance testing

### 🌐 Flutter (Profile Chrome)
- **Mode**: Profile mode
- **Device**: Chrome browser
- **Web Renderer**: Automatically selected (typically CanvasKit)
- **Use Case**: Web performance testing
- **Best for**: Testing scroll performance and web UI

### 🖥️ Flutter (Profile macOS)
- **Mode**: Profile mode
- **Device**: macOS desktop
- **Use Case**: Desktop app performance testing

### 🔍 Flutter (Profile with Tracing)
- **Mode**: Profile mode with startup tracing
- **Use Case**: Detailed performance analysis
- **Output**: Startup trace logs in console

### Flutter (Debug)
- **Mode**: Debug mode (development)
- **Use Case**: Regular development and debugging
- **Performance**: Slower, includes debug symbols

### Flutter (Release)
- **Mode**: Release mode (production)
- **Use Case**: Final performance verification
- **Performance**: Maximum performance, no profiling

## 🎯 Recommended Workflow for Performance Testing

1. **Start with Profile mode**:
   ```
   Select: 🚀 Flutter (Profile)
   Press F5
   ```

2. **Test the problematic area**:
   - Open the dashboard/home screen
   - Scroll up and down
   - Navigate between screens
   - Perform common actions

3. **Use Flutter DevTools**:
   - Open DevTools: `dart.openDevTools` or use the VS Code Flutter extension
   - Go to **Performance** tab
   - Record a performance timeline
   - Analyze frame rendering times

4. **Check for issues**:
   - Look for frame drops (should stay at 60fps / 16.67ms per frame)
   - Check for expensive rebuilds
   - Monitor memory usage
   - Look for long-running operations

## 🔧 Performance Profiling Tools

### Flutter DevTools Performance Tab
1. Run app in Profile mode
2. Open DevTools (click the link in the debug console or use command)
3. Go to **Performance** tab
4. Click **Record** button
5. Interact with your app
6. Click **Stop** and analyze results

### Timeline View
- Shows frame rendering times
- Identifies jank (frames taking >16ms)
- Highlights expensive widgets
- Shows rebuild counts

### CPU Profiler
1. In DevTools, go to **CPU Profiler** tab
2. Click **Record**
3. Perform actions in your app
4. Stop and analyze CPU usage
5. Look for hot spots

### Memory Profiler
1. In DevTools, go to **Memory** tab
2. Monitor memory usage over time
3. Take snapshots to compare
4. Look for memory leaks

## 📊 Key Metrics to Monitor

### Frame Rendering
- **Target**: 60 FPS (16.67ms per frame)
- **Acceptable**: 55-60 FPS
- **Problem**: < 55 FPS indicates performance issues

### Widget Rebuilds
- Monitor rebuild frequency
- Look for unnecessary rebuilds
- Use `RepaintBoundary` to isolate repaints

### Memory Usage
- Monitor for gradual increases (memory leaks)
- Check for large allocations
- Compare before/after snapshots

## 🐛 Common Performance Issues & Solutions

### Scrolling Lag
**Symptoms**: Janky scrolling, dropped frames
**Solutions**:
- ✅ Already implemented: `RepaintBoundary` around heavy widgets
- ✅ Already implemented: Lazy loading with `ListView.builder`
- ✅ Already implemented: Disabled chart interactions during scroll
- Check for expensive operations in `build()` methods
- Use `const` constructors where possible

### Slow Initial Load
**Symptoms**: Long startup time
**Solutions**:
- Use `Flutter (Profile with Tracing)` to see startup bottlenecks
- Lazy load heavy widgets
- Defer non-critical initializations

### High Memory Usage
**Symptoms**: App consumes too much memory
**Solutions**:
- Use Memory Profiler in DevTools
- Check for memory leaks in StatefulWidgets
- Dispose controllers and listeners properly
- Use `AutomaticKeepAliveClientMixin` sparingly

## 💡 Tips for Profile Mode

1. **Profile mode is different from Debug**:
   - Similar performance to Release mode
   - Allows profiling and debugging
   - No debug symbols (slightly faster)

2. **Use Chrome DevTools for Web**:
   - Run in Profile Chrome
   - Open Chrome DevTools (F12)
   - Use Performance tab to record
   - Analyze frame times

3. **Mobile Performance Testing**:
   - Always test on real devices
   - Profile mode on device is most accurate
   - Use Flutter DevTools for analysis

4. **Compare Before/After**:
   - Record performance before optimization
   - Make changes
   - Record again and compare
   - Measure improvement

## 🔍 Debugging Scroll Performance

1. **Run in Profile Chrome**:
   ```
   Select: 🌐 Flutter (Profile Chrome)
   Press F5
   ```

2. **Open Chrome DevTools**:
   - Press F12
   - Go to **Performance** tab
   - Click **Record** (circle icon)

3. **Test Scrolling**:
   - Scroll the dashboard up and down
   - Scroll for 3-5 seconds
   - Click **Stop**

4. **Analyze Results**:
   - Look at frame times (green/yellow/red bars)
   - Green = < 16ms (good)
   - Yellow = 16-50ms (acceptable)
   - Red = > 50ms (problem)
   - Check FPS counter (should be ~60)

5. **Identify Bottlenecks**:
   - Look for long-running tasks
   - Check JavaScript execution time
   - Monitor layout and paint times
   - Look for forced reflows

## 📝 Quick Commands

### Run Profile Mode from Terminal
```bash
# iOS
flutter run --profile -d 00008110-000C30E41AC2401E

# Chrome
flutter run --profile -d chrome

# macOS
flutter run --profile -d macos

# Web Server
flutter run --profile -d web-server
```

**Note**: In Flutter 3.x, web renderer selection is automatic. The `--web-renderer` flag has been deprecated.

### Open DevTools
```bash
# After running the app
flutter pub global run devtools

# Or use the URL shown in the console
```

## 🎯 Performance Checklist

- [ ] Run app in Profile mode
- [ ] Test scrolling performance
- [ ] Check frame rate (should be ~60 FPS)
- [ ] Monitor memory usage
- [ ] Use DevTools Performance tab
- [ ] Check for unnecessary rebuilds
- [ ] Verify lazy loading is working
- [ ] Test on real device
- [ ] Compare before/after metrics

## 📚 Additional Resources

- [Flutter Performance Best Practices](https://docs.flutter.dev/perf/best-practices)
- [Flutter DevTools Documentation](https://docs.flutter.dev/tools/devtools/overview)
- [Profiling Flutter Apps](https://docs.flutter.dev/tools/devtools/performance)

---

**Note**: Profile mode provides the most accurate performance measurements while still allowing debugging. Use it for all performance testing!


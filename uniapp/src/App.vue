<script>
export default {
  onLaunch: function () {
    console.log('App Launch')
  },
  onShow: function () {
    console.log('App Show')
  },
  onHide: function () {
    console.log('App Hide')
  }
}
</script>

<style>
/* ==========================================================================
   绍兴非遗小程序 · 全局样式
   纸白底 / 朱砂主色 / 鎏金点缀
   ========================================================================== */

page {
  background-color: #f7f4ee;
  font-family: -apple-system, "PingFang SC", "Helvetica Neue", Helvetica, sans-serif;
  color: #3a3733;
  font-size: 28rpx;
  line-height: 1.7;
  overflow-x: hidden;
  -webkit-font-smoothing: antialiased;
}

view,
text {
  box-sizing: border-box;
}

/* 卡片 */
.card {
  background: #fff;
  border-radius: 24rpx;
  border: 1rpx solid #f0eae0;
  box-shadow: 0 8rpx 24rpx rgba(28, 24, 20, 0.05);
}

/* 主按钮 */
.btn-primary {
  background: linear-gradient(135deg, #b8433a, #7a1b1b);
  color: #fff;
  border-radius: 999rpx;
  text-align: center;
  padding: 22rpx 0;
  font-size: 30rpx;
  letter-spacing: 4rpx;
  box-shadow: 0 12rpx 26rpx -12rpx rgba(122, 27, 27, 0.7);
}

.btn-outline {
  background: #fff;
  color: #9c2b2b;
  border: 1rpx solid #e0c9a6;
  border-radius: 999rpx;
  text-align: center;
  padding: 20rpx 0;
  font-size: 28rpx;
  letter-spacing: 2rpx;
}

/* 文字省略 */
.ellipsis {
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.ellipsis-2 {
  overflow: hidden;
  text-overflow: ellipsis;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
}

/* 区块标题 */
.section-title {
  font-family: "Songti SC", "Noto Serif SC", "STSong", serif;
  font-size: 34rpx;
  font-weight: 700;
  letter-spacing: 4rpx;
  color: #1b232b;
  margin: 44rpx 24rpx 24rpx;
  display: flex;
  align-items: center;
}

.section-title::before {
  content: "";
  width: 8rpx;
  height: 34rpx;
  border-radius: 4rpx;
  background: linear-gradient(180deg, #b8433a, #c9a063);
  margin-right: 16rpx;
}

/* 标签 */
.tag {
  display: inline-block;
  padding: 4rpx 16rpx;
  border-radius: 999rpx;
  background: rgba(156, 43, 43, 0.08);
  color: #9c2b2b;
  font-size: 22rpx;
  letter-spacing: 1rpx;
}

.tag-gold {
  background: rgba(201, 160, 99, 0.18);
  color: #8a6a34;
}

/* 分隔线 */
.divider {
  height: 1rpx;
  background: linear-gradient(90deg, transparent, #ece5d8, transparent);
  margin: 30rpx 24rpx;
}

/* 空状态 */
.empty {
  text-align: center;
  color: #9c968c;
  padding: 80rpx 0;
  font-size: 26rpx;
  letter-spacing: 2rpx;
}
</style>

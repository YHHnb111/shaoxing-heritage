<template>
  <div v-loading="loading">
    <!-- 总览卡片 -->
    <div class="stat-grid">
      <div v-for="card in cards" :key="card.key" class="stat-card">
        <div class="stat-head">
          <span class="stat-dot" :style="{ background: card.color }"></span>
          <span class="stat-label">{{ card.label }}</span>
        </div>
        <div class="stat-value">{{ overview[card.key] || 0 }}</div>
      </div>
    </div>

    <!-- 两个饼图 -->
    <el-row :gutter="14" class="chart-row">
      <el-col :span="12">
        <el-card>
          <template #header>非遗项目分类占比</template>
          <div ref="pieRef" class="chart-box"></div>
        </el-card>
      </el-col>
      <el-col :span="12">
        <el-card>
          <template #header>订单状态分布</template>
          <div ref="statusRef" class="chart-box"></div>
        </el-card>
      </el-col>
    </el-row>

    <!-- 趋势图 -->
    <el-row class="chart-row">
      <el-col :span="24">
        <el-card>
          <template #header>近 7 天订单趋势</template>
          <div ref="lineRef" class="chart-box tall"></div>
        </el-card>
      </el-col>
    </el-row>

    <!-- 浏览量排行 + 名录级别 -->
    <el-row :gutter="14" class="chart-row">
      <el-col :span="12">
        <el-card>
          <template #header>非遗项目浏览量 Top5</template>
          <div ref="topRef" class="chart-box"></div>
        </el-card>
      </el-col>
      <el-col :span="12">
        <el-card>
          <template #header>非遗名录级别分布</template>
          <div ref="levelRef" class="chart-box"></div>
        </el-card>
      </el-col>
    </el-row>

    <!-- 浏览趋势 -->
    <el-row class="chart-row">
      <el-col :span="24">
        <el-card>
          <template #header>近 7 天浏览趋势</template>
          <div ref="browseRef" class="chart-box tall"></div>
        </el-card>
      </el-col>
    </el-row>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted, onUnmounted } from 'vue'
import * as echarts from 'echarts'
import {
  statOverview,
  statHeritageCategory,
  statOrderStatus,
  statOrderTrend,
  statHeritageTop,
  statHeritageLevel,
  statBrowseTrend
} from '../../api/statistics'

const loading = ref(false)
const overview = reactive({})
const cards = [
  { key: 'heritageCount', label: '非遗项目', color: '#9c2b2b' },
  { key: 'inheritorCount', label: '传承人', color: '#a8813f' },
  { key: 'activityCount', label: '活动', color: '#8a5a3b' },
  { key: 'productCount', label: '商品', color: '#5b6f8a' },
  { key: 'orderCount', label: '订单', color: '#3c4d5c' },
  { key: 'userCount', label: '注册用户', color: '#5f7052' },
  { key: 'videoCount', label: '视频', color: '#7a3b4a' },
  { key: 'consultationCount', label: '咨询', color: '#8b847a' }
]

const pieRef = ref()
const statusRef = ref()
const lineRef = ref()
const topRef = ref()
const levelRef = ref()
const browseRef = ref()
const charts = []

const orderStatusText = ['待付款', '待发货', '待收货', '已完成', '退款', '已取消']
const palette = ['#9c2b2b', '#c9a063', '#5b6f8a', '#8a9c7c', '#a8813f', '#b8736a']
const axisStyle = {
  axisLine: { lineStyle: { color: '#e6dfd3' } },
  axisTick: { show: false },
  axisLabel: { color: '#8b847a', fontSize: 11 },
  splitLine: { lineStyle: { color: '#f2ece2' } }
}

function isEmpty(list, key = 'count') {
  return !list || !list.length || list.every((d) => !Number(d[key]))
}

function emptyGraphic(text) {
  return {
    graphic: [{
      type: 'text',
      left: 'center',
      top: 'middle',
      silent: true,
      style: {
        text,
        fill: '#bdb5a7',
        fontSize: 13,
        fontFamily: 'PingFang SC, Microsoft YaHei, sans-serif'
      }
    }]
  }
}

function handleResize() {
  charts.forEach((c) => c.resize())
}

onMounted(async () => {
  loading.value = true
  try {
    const [ov, hc, os, ot, ht, hl, bt] = await Promise.all([
      statOverview(),
      statHeritageCategory(),
      statOrderStatus(),
      statOrderTrend(),
      statHeritageTop(),
      statHeritageLevel(),
      statBrowseTrend()
    ])
    Object.assign(overview, ov.data)

    const baseText = { color: '#5a544c', fontFamily: 'PingFang SC, Microsoft YaHei, sans-serif' }

    // 非遗分类环形图
    const pie = echarts.init(pieRef.value)
    pie.setOption({
      textStyle: baseText,
      tooltip: { trigger: 'item' },
      legend: { bottom: 0, icon: 'circle', itemWidth: 8, itemHeight: 8, textStyle: { color: '#8b847a', fontSize: 11 } },
      color: palette,
      series: [{
        type: 'pie',
        radius: ['42%', '66%'],
        itemStyle: { borderColor: '#fff', borderWidth: 2 },
        label: { color: '#8b847a', fontSize: 11 },
        data: hc.data.map((d) => ({ name: d.name, value: d.count }))
      }]
    })
    charts.push(pie)

    // 订单状态环形图
    const statusChart = echarts.init(statusRef.value)
    statusChart.setOption({
      textStyle: baseText,
      tooltip: { trigger: 'item' },
      legend: { bottom: 0, icon: 'circle', itemWidth: 8, itemHeight: 8, textStyle: { color: '#8b847a', fontSize: 11 } },
      color: palette,
      series: [{
        type: 'pie',
        radius: ['42%', '66%'],
        itemStyle: { borderColor: '#fff', borderWidth: 2 },
        label: { color: '#8b847a', fontSize: 11 },
        data: os.data.map((d) => ({
          name: orderStatusText[d.status] || '未知',
          value: d.count
        }))
      }]
    })
    charts.push(statusChart)

    // 订单趋势柱状图
    const line = echarts.init(lineRef.value)
    line.setOption({
      textStyle: baseText,
      tooltip: { trigger: 'axis' },
      grid: { left: 44, right: 24, top: 30, bottom: 30 },
      xAxis: { type: 'category', data: ot.data.map((d) => d.date.slice(5)), ...axisStyle, splitLine: undefined },
      yAxis: { type: 'value', minInterval: 1, ...axisStyle, axisLine: { show: false } },
      series: [{
        name: '订单数',
        type: 'bar',
        barWidth: '38%',
        itemStyle: {
          borderRadius: [4, 4, 0, 0],
          color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
            { offset: 0, color: '#b8433a' },
            { offset: 1, color: '#7a1b1b' }
          ])
        },
        data: ot.data.map((d) => d.count)
      }]
    })
    if (isEmpty(ot.data)) line.setOption(emptyGraphic('近 7 天暂无订单数据'))
    charts.push(line)

    // 浏览量 Top5 横向柱状图
    const topChart = echarts.init(topRef.value)
    const topData = ht.data.slice().reverse()
    topChart.setOption({
      textStyle: baseText,
      tooltip: { trigger: 'axis', axisPointer: { type: 'shadow' } },
      grid: { left: 10, right: 46, top: 20, bottom: 20, containLabel: true },
      xAxis: { type: 'value', minInterval: 1, ...axisStyle, axisLine: { show: false } },
      yAxis: {
        type: 'category',
        data: topData.map((d) => d.name),
        ...axisStyle,
        splitLine: { show: false },
        axisLabel: { color: '#5a544c', fontSize: 11.5, width: 96, overflow: 'truncate' }
      },
      series: [{
        name: '浏览量',
        type: 'bar',
        barWidth: '52%',
        itemStyle: {
          borderRadius: [0, 4, 4, 0],
          color: new echarts.graphic.LinearGradient(1, 0, 0, 0, [
            { offset: 0, color: '#b8433a' },
            { offset: 1, color: '#8a2020' }
          ])
        },
        label: { show: true, position: 'right', color: '#9c968c', fontSize: 11 },
        data: topData.map((d) => d.viewCount)
      }]
    })
    charts.push(topChart)

    // 非遗名录级别分布（横向条形，长名称截断显示）
    const levelChart = echarts.init(levelRef.value)
    levelChart.setOption({
      textStyle: baseText,
      tooltip: { trigger: 'axis', axisPointer: { type: 'shadow' } },
      grid: { left: 10, right: 46, top: 20, bottom: 16, containLabel: true },
      xAxis: { type: 'value', minInterval: 1, ...axisStyle, axisLine: { show: false } },
      yAxis: {
        type: 'category',
        data: hl.data.map((d) => d.name),
        ...axisStyle,
        splitLine: { show: false },
        axisLabel: { color: '#5a544c', fontSize: 11.5, width: 118, overflow: 'truncate' }
      },
      series: [{
        name: '项目数',
        type: 'bar',
        barWidth: '52%',
        itemStyle: {
          borderRadius: [0, 4, 4, 0],
          color: new echarts.graphic.LinearGradient(1, 0, 0, 0, [
            { offset: 0, color: '#d5b47c' },
            { offset: 1, color: '#a8813f' }
          ])
        },
        label: { show: true, position: 'right', color: '#9c968c', fontSize: 11 },
        data: hl.data.map((d) => d.count)
      }]
    })
    charts.push(levelChart)

    // 近 7 天浏览趋势
    const browseChart = echarts.init(browseRef.value)
    browseChart.setOption({
      textStyle: baseText,
      tooltip: { trigger: 'axis' },
      grid: { left: 44, right: 24, top: 30, bottom: 30 },
      xAxis: { type: 'category', boundaryGap: false, data: bt.data.map((d) => d.date.slice(5)), ...axisStyle, splitLine: undefined },
      yAxis: { type: 'value', minInterval: 1, ...axisStyle, axisLine: { show: false } },
      series: [{
        name: '浏览次数',
        type: 'line',
        smooth: true,
        symbolSize: 6,
        lineStyle: { width: 2, color: '#5b6f8a' },
        itemStyle: { color: '#5b6f8a' },
        areaStyle: {
          opacity: 0.9,
          color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
            { offset: 0, color: 'rgba(91, 111, 138, 0.28)' },
            { offset: 1, color: 'rgba(91, 111, 138, 0.02)' }
          ])
        },
        data: bt.data.map((d) => d.count)
      }]
    })
    if (isEmpty(bt.data)) browseChart.setOption(emptyGraphic('近 7 天暂无浏览记录'))
    charts.push(browseChart)

    window.addEventListener('resize', handleResize)
  } finally {
    loading.value = false
  }
})

onUnmounted(() => {
  window.removeEventListener('resize', handleResize)
  charts.forEach((c) => c.dispose())
})
</script>

<style scoped>
.stat-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 12px;
}

.stat-card {
  padding: 16px 16px 18px;
  background: #fff;
  border: 1px solid var(--line);
  border-radius: 14px;
  transition: all 0.35s var(--ease);
}

.stat-card:hover {
  border-color: rgba(201, 160, 99, 0.5);
  box-shadow: 0 14px 30px -24px rgba(28, 24, 20, 0.5);
}

.stat-head {
  display: flex;
  align-items: center;
  gap: 7px;
}

.stat-dot {
  width: 6px;
  height: 6px;
  border-radius: 50%;
  flex: none;
}

.stat-label {
  font-size: 12px;
  letter-spacing: 0.04em;
  color: var(--el-text-color-secondary);
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.stat-value {
  margin-top: 8px;
  font-family: var(--font-serif);
  font-size: 27px;
  font-weight: 700;
  color: var(--ink);
  letter-spacing: 0.02em;
}

.chart-row {
  margin-top: 14px;
}

.chart-box {
  height: 300px;
}

.chart-box.tall {
  height: 320px;
}

@media (max-width: 1100px) {
  .stat-grid {
    grid-template-columns: repeat(2, 1fr);
  }
}
</style>

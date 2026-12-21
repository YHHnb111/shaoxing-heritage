<template>
  <div class="sx-map">
    <div v-if="!ready" class="loading">地图加载中…</div>
    <svg v-else :viewBox="`0 0 ${W} ${H}`" preserveAspectRatio="xMidYMid meet" role="img" aria-label="绍兴市区县非遗分布地图">
      <defs>
        <linearGradient id="sxFill" x1="0" y1="0" x2="0.4" y2="1">
          <stop offset="0%" stop-color="#fffdf9" />
          <stop offset="100%" stop-color="#f2ebdf" />
        </linearGradient>
        <linearGradient id="sxActive" x1="0" y1="0" x2="0.5" y2="1">
          <stop offset="0%" stop-color="#b8433a" />
          <stop offset="100%" stop-color="#7a1b1b" />
        </linearGradient>
        <filter id="sxShadow" x="-20%" y="-20%" width="140%" height="140%">
          <feDropShadow dx="0" dy="6" stdDeviation="8" flood-color="#1b1410" flood-opacity="0.16" />
        </filter>
      </defs>

      <g class="regions">
        <path
          v-for="r in shapes"
          :key="r.name"
          :d="r.d"
          fill-rule="evenodd"
          :class="['region', { active: r.name === active, dim: active && r.name !== active, hover: r.name === hover }]"
          @mouseenter="hover = r.name"
          @mouseleave="hover = ''"
          @click="$emit('select', r.name)"
        />
      </g>

      <g class="marks">
        <g
          v-for="r in shapes"
          :key="'m' + r.name"
          :class="['mark', { active: r.name === active, dim: active && r.name !== active }]"
          @mouseenter="hover = r.name"
          @mouseleave="hover = ''"
          @click="$emit('select', r.name)"
        >
          <circle v-if="r.name === active" :cx="r.cx" :cy="r.cy" r="26" class="pulse" />
          <circle :cx="r.cx" :cy="r.cy" r="15" class="dot" />
          <text :x="r.cx" :y="r.cy + 4.5" text-anchor="middle" class="num">{{ counts[r.name] || 0 }}</text>
          <text :x="r.cx" :y="r.cy + 34" text-anchor="middle" class="nm">{{ r.short }}</text>
        </g>
      </g>
    </svg>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'

defineProps({
  counts: { type: Object, default: () => ({}) },
  active: { type: String, default: '' }
})
defineEmits(['select'])

const W = 780
const H = 660
const shapes = ref([])
const hover = ref('')
const ready = ref(false)

const SHORT = {
  越城区: '越城',
  柯桥区: '柯桥',
  上虞区: '上虞',
  诸暨市: '诸暨',
  嵊州市: '嵊州',
  新昌县: '新昌'
}

// 多边形面积质心（取面积最大的环）
function centroid(poly) {
  let best = null
  let bestArea = 0
  for (const ring of poly) {
    let a = 0
    let cx = 0
    let cy = 0
    for (let i = 0; i < ring.length - 1; i++) {
      const x1 = ring[i][0]
      const y1 = ring[i][1]
      const x2 = ring[i + 1][0]
      const y2 = ring[i + 1][1]
      const f = x1 * y2 - x2 * y1
      a += f
      cx += (x1 + x2) * f
      cy += (y1 + y2) * f
    }
    a *= 0.5
    const area = Math.abs(a)
    if (area > bestArea && a !== 0) {
      bestArea = area
      best = [cx / (6 * a), cy / (6 * a)]
    }
  }
  if (best) return best
  const ring = poly[0]
  let sx = 0
  let sy = 0
  ring.forEach((p) => {
    sx += p[0]
    sy += p[1]
  })
  return [sx / ring.length, sy / ring.length]
}

onMounted(async () => {
  const res = await fetch('/geo/shaoxing.json')
  const geo = await res.json()

  // 收集所有坐标，算出经纬度包围盒
  const polys = []
  geo.features.forEach((f) => {
    const g = f.geometry
    const list = g.type === 'Polygon' ? [g.coordinates] : g.coordinates
    polys.push({ name: f.properties.name, polygons: list })
  })

  let minX = Infinity
  let maxX = -Infinity
  let minY = Infinity
  let maxY = -Infinity
  polys.forEach((p) =>
    p.polygons.forEach((poly) =>
      poly.forEach((ring) =>
        ring.forEach(([x, y]) => {
          if (x < minX) minX = x
          if (x > maxX) maxX = x
          if (y < minY) minY = y
          if (y > maxY) maxY = y
        })
      )
    )
  )

  const pad = 46
  const s = Math.min((W - pad * 2) / (maxX - minX), (H - pad * 2) / (maxY - minY))
  const offX = (W - (maxX - minX) * s) / 2
  const offY = (H - (maxY - minY) * s) / 2
  const px = (x) => offX + (x - minX) * s
  const py = (y) => H - offY - (y - minY) * s

  shapes.value = polys.map((p) => {
    let d = ''
    p.polygons.forEach((poly) => {
      poly.forEach((ring) => {
        ring.forEach(([x, y], i) => {
          d += (i === 0 ? 'M' : 'L') + px(x).toFixed(1) + ' ' + py(y).toFixed(1)
        })
        d += 'Z'
      })
    })
    const c = centroid(p.polygons.flat())
    return {
      name: p.name,
      short: SHORT[p.name] || p.name,
      d,
      cx: px(c[0]),
      cy: py(c[1])
    }
  })
  ready.value = true
})
</script>

<style scoped>
.sx-map {
  width: 100%;
  height: 100%;
  display: flex;
  align-items: center;
  justify-content: center;
}

.sx-map svg {
  width: 100%;
  height: 100%;
  overflow: visible;
}

.loading {
  font-size: 13px;
  letter-spacing: 0.14em;
  color: #b3a897;
}

.region {
  fill: url(#sxFill);
  stroke: rgba(201, 160, 99, 0.55);
  stroke-width: 1.1;
  stroke-linejoin: round;
  cursor: pointer;
  transition: fill 0.45s cubic-bezier(0.22, 0.61, 0.36, 1), opacity 0.4s ease;
}

.region.hover {
  fill: #f7ece6;
}

.region.active {
  fill: url(#sxActive);
  stroke: rgba(255, 255, 255, 0.5);
  stroke-width: 1.4;
  filter: url(#sxShadow);
}

.region.dim {
  opacity: 0.55;
}

.mark {
  cursor: pointer;
  transition: opacity 0.4s ease;
}

.mark.dim {
  opacity: 0.5;
}

.mark .dot {
  fill: #fffdf9;
  stroke: rgba(156, 43, 43, 0.55);
  stroke-width: 1.4;
  transition: all 0.4s cubic-bezier(0.22, 0.61, 0.36, 1);
}

.mark.active .dot {
  fill: #fff8ee;
  stroke: #e3c48d;
  stroke-width: 2;
}

.mark .num {
  font-family: 'Noto Serif SC', 'Songti SC', serif;
  font-size: 14px;
  font-weight: 600;
  fill: #9c2b2b;
  pointer-events: none;
}

.mark.active .num {
  fill: #7a1b1b;
}

.mark .nm {
  font-family: 'Songti SC', 'Noto Serif SC', serif;
  font-size: 13px;
  letter-spacing: 0.16em;
  fill: #4a453d;
  pointer-events: none;
}

.mark.active .nm {
  fill: #7a1b1b;
  font-weight: 600;
}

.mark:hover .dot {
  stroke: #9c2b2b;
}

.pulse {
  fill: rgba(201, 160, 99, 0.16);
  stroke: rgba(201, 160, 99, 0.5);
  stroke-width: 1;
  transform-box: fill-box;
  transform-origin: center;
  animation: sxPulse 2.6s ease-out infinite;
}

@keyframes sxPulse {
  0% {
    transform: scale(0.7);
    opacity: 0.9;
  }
  70% {
    transform: scale(1.08);
    opacity: 0.15;
  }
  100% {
    transform: scale(1.1);
    opacity: 0;
  }
}
</style>

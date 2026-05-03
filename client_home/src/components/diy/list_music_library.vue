<template>
	<div class="diy_home diy_list diy_music_library" id="diy_music_library_list">
		<!-- 列表 -->
		<div class="diy_view_list list list-x" v-if="show">
			<router-link class="diy_card goods diy_list_box_wrap" v-for="(o, i) in list" :key="i"
				@click.native="handleClick(o)"
				:to="'/music_library/details?music_library_id=' + o['music_library_id']">
				<!-- 图片 -->
				<div class="diy_list_img_box" v-if="imgList.length" >
					<div class="diy_row" v-for="(item,index) in imgList" :key="item+index" v-show="$check_field('get',item.name,'/music_library/details') && +item.is_img_list">
						<div class="diy_title diy_list_img_title">
							<span>{{item.title}}:</span>
						</div>
						<div class="diy_field diy_img">
							<img :src="$fullUrl(o[item.name])" style="width:100%;height:100%" />
						</div>
					</div>
				</div>
				<!-- 内容 -->
				<div class="diy_list_item_box">
					<div class="diy_list_item_content" v-for="(item,index) in showItemList" :key="item+index">
						<div class="diy_row" :class="{[item.name]:true}" v-if="$check_field('get',item.name,'/music_library/details') && +item.is_img_list">
							<div class="diy_title">
								<span>{{item.title}}:</span>
							</div>
							<div class="diy_field diy_text">
								<span v-if="item.type == 'UID'" v-text="get_user_name(o[item.name])"></span>
								<span v-else-if="item.type == '日期'" v-text="$toTime(o[item.name],'yyyy-MM-dd')"></span>
								<span v-else-if="item.type == '时间'" v-text="$toTime(o[item.name],'hh:mm:ss')"></span>
								<span v-else-if="item.type == '日长'" v-text="$toTime(o[item.name],'yyyy-MM-dd hh:mm:ss')"></span>
								<span v-else v-text="o[item.name]"></span>
							</div>
						</div>
					</div>
				</div>
			</router-link>
		</div>
		<!-- 表格 -->
		<div class="diy_view_table" v-else>
			<table class="diy_table">
				<tr class="diy_row">
					<th class="diy_title" v-if="$check_field('get','music_name')">音乐名称</th>
					<th class="diy_title" v-if="$check_field('get','cover')">封面</th>
					<th class="diy_title" v-if="$check_field('get','music_category')">音乐类别</th>
					<th class="diy_title" v-if="$check_field('get','singer')">歌手</th>
					<th class="diy_title" v-if="$check_field('get','issue_date')">发行日期</th>
				</tr>
				<tr class="diy_row" v-for="(o,i) in list" :key="o+i">
					<td class="diy_field diy_text" v-if="$check_field('get','music_name')">
						<span>{{ o['music_name'] }}</span>
					</td>
					<td class="diy_field" v-if="$check_field('get','cover')">
						<img class="diy_img" :src="o['cover']" />
					</td>
					<td class="diy_field diy_text" v-if="$check_field('get','music_category')">
						<span>{{ o['music_category'] }}</span>
					</td>
					<td class="diy_field diy_text" v-if="$check_field('get','singer')">
						<span>{{ o['singer'] }}</span>
					</td>
					<td class="diy_field diy_date" v-if="$check_field('get','issue_date')">
						<span>{{ $toTime(o['issue_date'] ,'yyyy-MM-dd') }}</span>
					</td>
				</tr>
			</table>
		</div>
	</div>
</template>

<script>
export default {
	props: {
		list: {
			type: Array,
			default: () => []
		},
		show: {
			type: Boolean,
			default: () => true
		}
	},
	data() {
		return {
			imgList: [
				{ title: "封面", name: "cover", type: "图片", is_img_list: "1" }
			],
			itemList: [
				{ title: "音乐名称", name: "music_name", type: "文本", is_img_list: "1" },
				{ title: "音乐类别", name: "music_category", type: "下寻", is_img_list: "1" },
				{ title: "歌手", name: "singer", type: "下寻", is_img_list: "1" },
				{ title: "音频", name: "audio_frequency", type: "音频", is_img_list: "0" },
				{ title: "发行日期", name: "issue_date", type: "日期", is_img_list: "0" }
			],
			richList: [
				{ title: "详情", name: "details", type: "编辑" }
			]
		};
	},
	methods: {
		handleClick(o) {
			let user_id = this.$store.state.user.user_id;
			let music_id = o.music_library_id;
			this.$post("http://localhost:5000/recommendation/click", {
				user_id,
				music_id
			}, (res) => {
				console.log("点击反馈成功", res);
			});
		}
	},
	created() {},
	computed: {
		showItemList() {
			let arr = [];
			let _type = ["视频", "音频", "文件"];
			this.itemList.forEach(item => {
				if (_type.indexOf(item.type) === -1 && !!+item.is_img_list) {
					arr.push(item);
				}
			});
			return arr.slice(0, 4);
		}
	}
};
</script>

<style scoped>
/* 样式保持不变 */
</style>

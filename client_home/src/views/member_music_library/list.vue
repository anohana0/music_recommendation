<template>
	<div class="diy_list page_member_music_library" id="member_music_library_list">
		<div class="warp">
			<div class="container diy_list_container">
				<div class="diy_list_title">
					<div class="col">
						<span class="title">会员乐库列表</span>
					</div>
				</div>
				<div class="row diy_list_search">
					<div class="col">
						<!-- 搜索栏 -->
						<div class="view">
							<b-form-input size="sm" class="mr-sm-2" placeholder="音乐名称搜索"
								v-model="query['music_name']" />
							<b-form-input size="sm" class="mr-sm-2" placeholder="歌手搜索" v-model="query['singer']" />
							<b-form-input size="sm" class="mr-sm-2" placeholder="音乐类别搜索"
								v-model="query['music_category']" />
							<b-button size="sm" @click="search()">
								<b-icon icon="search" />
							</b-button>
						</div>
						<!-- /搜索栏 -->
					</div>
				</div>
				<div class="diy_list_select_box">
					<div class="diy_list_dropdown_box">
						<div class="col">
							<!-- 筛选 -->
							<div class="view">

								<b-dropdown text="音乐类别" variant="outline-dark" left>
									<b-dropdown-item @click="filter_set('全部','music_category')">全部</b-dropdown-item>
									<b-dropdown-item v-for="(o, i) in list_music_category" :key="i"
										@click="filter_set(o['music_category'],'music_category')">
										{{ o['music_category'] }}
									</b-dropdown-item>
								</b-dropdown>
								<b-dropdown text="歌手" variant="outline-dark" left>
									<b-dropdown-item @click="filter_set('全部','singer')">全部</b-dropdown-item>
									<b-dropdown-item v-for="(o, i) in list_singer" :key="i"
										@click="filter_set(o['singer'],'singer')">
										{{ o['singer'] }}
									</b-dropdown-item>
								</b-dropdown>
							</div>
							<!-- /筛选 -->
						</div>
					</div>
					<div class="diy_list_sort_box">
						<div class="col">
							<!-- 排序 -->
							<div class="view">
								<b-dropdown text="排序" variant="outline-dark" left>
									<b-dropdown-item v-for="(o, i) in list_sort" :key="i" @click="set_sort(o)">
										{{ o.name }}
									</b-dropdown-item>
								</b-dropdown>
							</div>
							<!--/排序 -->
						</div>
					</div>
				</div>
				<div class="row diy_list_box">
					<div class="col">
						<!-- 列表 -->
						<list_member_music_library :list="list" />
						<!-- /列表 -->
					</div>
				</div>
				<div class="row diy_list_page_box">
					<div class="col overflow-auto flex_cc">
						<!-- 分页器 -->
						<b-pagination v-model="query.page" :total-rows="count" :per-page="query.size"
							@change="goToPage" />
					</div>
				</div>
			</div>
		</div>
	</div>
</template>

<script>
	import list_member_music_library from "@/components/diy/list_member_music_library.vue";
	import diy_pager from "@/components/diy/diy_pager";
	import mixin from "@/mixins/page.js";

	export default {
		mixins: [mixin],
		components: {
			diy_pager,
			list_member_music_library
		},
		data() {
			return {
				url_get_list: "~/member_music_library/get_list?like=0",

				// 查询条件
				query: {
					keyword: "",
					page: 1,
					size: 10,
					"music_name": "", // 音乐名称
					"singer": "", // 歌手
					"music_category": "", // 音乐类别
				},

				// 排序内容
				list_sort: [{
					name: "创建时间从高到低",
					value: "create_time desc",
				},
				{
					name: "创建时间从低到高",
					value: "create_time asc",
				},
				{
					name: "更新时间从高到低",
					value: "update_time desc",
				},
				{
					name: "更新时间从低到高",
					value: "update_time asc",
				},
				{
					name: "音乐名称正序",
					value: "music_name asc",
				},
				{
					name: "音乐名称倒序",
					value: "music_name desc",
				},
				{
					name: "歌手正序",
					value: "singer asc",
				},
				{
					name: "歌手倒序",
					value: "singer desc",
				},
				{
					name: "音乐类别正序",
					value: "music_category asc",
				},
				{
					name: "音乐类别倒序",
					value: "music_category desc",
				},
				],
				// 歌手列表
				"list_singer": [],
				// 音乐类别列表
				"list_music_category": [],
			}
		},
		methods: {
			get_list_before(param) {
			},
			/**
			 * 筛选选择
			 */
			filter_set(o, key) {
				if (o == "全部") {
					this.query[key] = "";
				} else {
					this.query[key] = o;
				}
				this.search();
			},

			/**
			 * 排序
			 */
			set_sort(o) {
				this.query.orderby = o.value;
				this.search();
			},
			/**
			 * 获取歌手列表
			 */
			async get_list_singer() {
				var json = await this.$get("~/singer_management/get_list?");
				if (json.result) {
					this.list_singer = json.result.list;
				} else if (json.error) {
					console.log(json.error);
				}
			},
			/**
			 * 获取音乐类别列表
			 */
			async get_list_music_category() {
				var json = await this.$get("~/music_classification/get_list?");
				if (json.result) {
					this.list_music_category = json.result.list;
				} else if (json.error) {
					console.log(json.error);
				}
			},

			/**
			 * 筛选
			 */
			filter_singer(o) {
				if (o == "全部") {
					this.query["singer"] = "";
				} else {
					this.query["singer"] = o;
				}
				this.search();
			},
			filter_music_category(o) {
				if (o == "全部") {
					this.query["music_category"] = "";
				} else {
					this.query["music_category"] = o;
				}
				this.search();
			},

			/**
			 * 重置
			 */
			reset() {
				this.query.music_name = ""
				this.query.singer = ""
				this.query.music_category = ""
				this.search();
			},

			// 返回条数
			toSize(i) {
				this.query.size = i;
				this.first();
			},

			// 返回页数
			toPage(i) {
				this.query.page = i;
				this.first();
			},

			goToPage(v) {
				this.query.page = v;
				this.goToNew(v)
			},
		},
		computed: {
		},
		created() {
			/**
			 * 获取歌手列表
			 */
			this.get_list_singer();
			/**
			 * 获取音乐类别列表
			 */
			this.get_list_music_category();
		}
	}
</script>

<style>
</style>
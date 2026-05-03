<template>
	<div class="diy_details_box diy_div_music_library">
		<div class="warp">
			<div class="container">
				<div class="details_title">详情</div>
				<div class="row">
					<div class="row_top_wrap">
						<!-- 图片 -->
						<div class="row_1" v-if="imgList.length">
							<div class="diy_img" v-for="(item,index) in imgList" :key="item+index">
								<img :src="$fullUrl(obj[item.name])" />
							</div>
						</div>
						<!-- 内容 -->
						<div class="row_2" :class="{flex_row2: !imgList.length}">
							<div :class="{flex_row2_item: !imgList.length}" v-for="(item,index) in itemList"
								:key="item+index" v-show="$check_field('get',item.name)">
								<div class="view">
									<div class="diy_title">
										<span>{{item.title}}:</span>
									</div>

									<div class="diy_field diy_uid" :class="{flex_row2_item_text:imgList.length}"
										v-if="item.type == 'UID'">
										<span>
											{{ get_user_info(obj[item.name]) }}
										</span>
									</div>
									<div class="diy_field diy_video" :class="{flex_row2_item_text:imgList.length}"
										v-else-if="item.type == '视频'">
										<router-link :to="'/media/video?filename=' + $fullUrl(obj[item.name])"
											v-if="obj[item.name]">
											<span>
												查看视频
											</span>
										</router-link>
									</div>
									<div class="diy_field diy_music" :class="{flex_row2_item_text:imgList.length}"
										v-else-if="item.type == '音频'">
										<audio v-if="obj[item.name]" style="text-align: left"
											:src="$fullUrl(obj[item.name])" controls loop></audio>
									</div>
									<div class="diy_field diy_music" :class="{flex_row2_item_text:imgList.length}"
										v-else-if="item.type == '文件'">
										<a :href="$fullUrl(obj[item.name])" target="_blank"
											style="color: rgb(64, 158, 255);">点击下载</a>
									</div>
									<div class="diy_field diy_date" :class="{flex_row2_item_text:imgList.length}"
										v-else-if="item.type == '日期'">
										<span>
											{{ $toTime(obj[item.name] ,"yyyy-MM-dd") }}
										</span>
									</div>
									<div class="diy_field diy_time" :class="{flex_row2_item_text:imgList.length}"
										v-else-if="item.type == '时间'">
										<span>
											{{ $toTime(obj[item.name] ,"hh:mm:ss") }}
										</span>
									</div>
									<div class="diy_field diy_datetime" :class="{flex_row2_item_text:imgList.length}"
										v-else-if="item.type == '日长'">
										<span>
											{{ $toTime(obj[item.name] ,"yyyy-MM-dd hh:mm:ss") }}
										</span>
									</div>
									<div class="diy_field diy_phone" :class="{flex_row2_item_text:imgList.length}"
										v-else-if="item.type == '电话' || item.type == '手机'">
										<span>
											{{ obj[item.name] }}
										</span>
									</div>
									<div class="diy_field diy_number" :class="{flex_row2_item_text:imgList.length}"
										v-else-if="item.type == '数字'">
										<span>
											{{ obj[item.name] }}
										</span>
									</div>
									<div class="diy_field diy_desc" :class="{flex_row2_item_text:imgList.length}"
										v-else-if="item.type == '多文本'">
										<div>
											{{ obj[item.name] }}
										</div>
									</div>
									<!-- <div class="diy_field diy_html"  v-else-if="item.type == '编辑'" v-html="obj[item.name]" >

								</div> -->
									<div class="diy_field diy_text" :class="{flex_row2_item_text:imgList.length}"
										v-else>
										<span>
											{{ obj[item.name] }}
										</span>
									</div>
								</div>
							</div>
						</div>
					</div>
					<div class="view praise_wrap">
						<span class="diy_title">点赞数：</span> <span class="diy_field diy_text">
							{{ praiseLen }}
						</span>
					</div>
					<div class="details_btn_wrap">
						<button class="btn btn-primary details_btn" v-if="$check_action('/music_library/details','set')"
							@click="change_praise()">点赞</button>
						<button class="btn btn-primary details_btn" v-if="$check_action('/music_library/details','set')"
							@click="change_collect()">收藏</button>
					</div>
					<!-- 富文本 -->
					<div class="rich_text" v-for="(item,index) in richList" :key="item+index"
						v-show="$check_field('get',item.name)">
						<div class="view">
							<div class="diy_title">
								<span v-text="item.title"></span>
							</div>
							<div class="diy_html" v-html="obj[item.name]">

							</div>
						</div>
					</div>

				</div>
			</div>
		</div>
	</div>
</template>

<script>
	import mixin from "@/mixins/component.js";
	import mixinPage from "@/mixins/page.js";

	export default {
		mixins: [mixin, mixinPage],
		components: {

		},
		props: {
			obj: {
				type: Object,
				default: function () {
					return {};
				},
			}
		},
		data() {
			return {
				praiseLen: 0, // 先给个默认值
				imgList: [
					{
						title: "封面",
						name: "cover",
						type: "图片"
					},
				],
				itemList: [
					{
						title: "音乐名称",
						name: "music_name",
						type: "文本"
					},
					{
						title: "音乐类别",
						name: "music_category",
					},
					{
						title: "歌手",
						name: "singer",
					},
					{
						title: "音频",
						name: "audio_frequency",
						type: "音频"
					},
					{
						title: "发行日期",
						name: "issue_date",
						type: "日期"
					},
				],
				richList: [
					{
						title: "详情",
						name: "details",
						type: "编辑"
					},
				],
			};
		},
		methods: {
			/**
		 * 改变点赞数
		 */
			change_praise(obj) {
				var user_id = this.user.user_id;

				var query = {
					source_table: "music_library",
					source_field: "music_library_id",
					source_id: this.obj["music_library_id"],
					user_id
				};

				var _this = this;

				// 点赞状态
				if (this.state_praise) {
					this.state_praise = false;
					this.$get('~/praise/del?', query, (res) => {
						if (res.result) {
							_this.praiseLen = parseInt(_this.praiseLen) - 1;
							var praise_len = _this.praiseLen;
							this.$post('~/music_library/set?music_library_id=' + _this.obj["music_library_id"], {
								praise_len
							}, (res) => {
								if (res.result) {
									console.log("添加点赞数状态：", res.result);
								}
								else if (res.error) {
									console.error(res.error);
								}
							});
							// this.$toast("取消点赞");
							this.$message.success("取消点赞")
						}
						else if (res.error) {
							this.$toast(res.error.message);
							console.error(res.error);
						}
					});
				} else {
					this.state_praise = true;
					this.$post('~/praise/add?', query, (res) => {
						if (res.result) {
							_this.praiseLen = parseInt(_this.praiseLen) + 1;
							var praise_len = _this.praiseLen;
							this.$post('~/music_library/set?music_library_id=' + _this.obj["music_library_id"], {
								praise_len
							}, (res) => {
								if (res.result) {
									console.log("添加点赞数状态：", res.result);
								}
								else if (res.error) {
									console.error(res.error);
								}
							});
							// this.$toast("点赞成功");
							this.$message.success("点赞成功")
							if (this.recommendation_id) {
								this.$post("/recommendation/click", {
									id: this.recommendation_id
								}, (res) => {
									console.log("点击反馈成功");
								});
							}

						}
						else if (res.error) {
							this.$toast(res.error.message);
							console.error(res.error);
						}
					});
				};
			},
			/**
			 * 获取点赞
			 */
			get_praise() {
				var user_id = this.$store.state.user.user_id;
				this.$get("~/praise/count?", {
					source_table: "music_library",
					source_field: "music_library_id",
					source_id: this.obj.music_library_id,
					user_id
				}, (res) => {
					if (res.result || res.result === 0) {
						console.log("sadsfasf" + JSON.stringify(res))
						this.state_praise = res.result ? true : false;
						console.log("点赞状态：", this.state_praise);
					}
					else if (res.error) {
						this.$toast(res.error.message);
						console.error(res.error);
					}
				})
			},
			/**
		 * 改变收藏状态
		 */
			change_collect() {
				var user_id = this.user.user_id;

				var query = {
					source_table: "music_library",
					source_field: "music_library_id",
					source_id: this.obj["music_library_id"],
					user_id
				};

				// 收藏状态
				if (this.state_collect) {
					this.state_collect = false;
					this.$get('~/collect/del?', query, (res) => {
						if (res.result) {
							// this.$toast("取消收藏");
							this.$message.success("取消收藏")
						}
						else if (res.error) {
							this.$toast(res.error.message);
							console.error(res.error);
						}
					});
				} else {
					this.state_collect = true;
					query.title = this.obj.music_name
					query.img = this.obj.cover
					this.$post('~/collect/add?', query, (res) => {
						if (res.result) {
							// this.$toast("收藏成功");
							this.$message.success("收藏成功")
						}
						else if (res.error) {
							this.$toast(res.error.message);
							console.error(res.error);
						}
					});
				};
			},
			check_collect() {
				var user_id = this.$store.state.user.user_id;
				var music_library_id = this.obj.music_library_id;
				this.$get('~/collect/count?', {
					user_id,
					source_table: "music_library",
					source_field: "music_library_id",
					source_id: music_library_id
				}, (res) => {
					this.state_collect = res.result
				});
			}
		},
		created() {
			setTimeout(() => {
				this.get_praise();
				this.check_collect();
				this.praiseLen = this.obj["praise_len"]; // 👍 安全访问 props
			}, 1000);
		}
		,
		watch: {
			obj: {
				deep: true,
				handler() {
					this.praiseLen = this.obj["praise_len"]
				}
			}
		},
	};
</script>
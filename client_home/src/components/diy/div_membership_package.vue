<template>
	<div class="diy_details_box diy_div_membership_package">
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
											:src="$fullUrl(obj[item.name])" controls></audio>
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
					<div class="details_btn_wrap">
						<!-- <button class="btn btn-primary details_btn" v-if="$check_action('/member_handling/edit','add')" @click="to_form('/member_handling/edit')" >办理 </button> -->
						<button class="btn btn-primary details_btn" @click="openPayDialog">办理 </button>

					</div>

					<el-dialog title="会员支付" :visible.sync="showPayDialog" width="400px">
						<p>套餐：{{ obj.package_name }}</p>
						<p>价格：¥ {{ obj.price }}</p>
						<div style="text-align: center; margin-top: 20px;">
							<el-button type="primary" @click="submitPay">确认支付</el-button>
							<el-button @click="showPayDialog = false">取消</el-button>
						</div>
					</el-dialog>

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
				showPayDialog: false,
				praiseLen: this.obj["praise_len"],
				imgList: [
				],
				itemList: [
					{
						title: "套餐名称",
						name: "package_name",
						type: "文本"
					},
					{
						title: "价格",
						name: "price",
						type: "数字"
					},
				],
				richList: [
					{
						title: "详情",
						name: "details",
						type: "多文本"
					},
				],
			};
		},
		methods: {
			openPayDialog() {
				this.showPayDialog = true; // 打开支付弹窗
			},
			submitPay() {
				let _this = this;
				let url = this.$toUrl({}, "~/user/set?user_id=" + this.$store.state.user.user_id);
				let param = { "user_group": "会员" };  //  只传 user_group，不要 user_id

				this.$post(url, param, function (json, status) {
					// console.log("提交结果：", json);
					if (json.result) {
						_this.$toast('支付成功！', 'success');
						_this.showPayDialog = false;
						_this.addMemberHandling();
						_this.addMember();

					} else if (json.error) {
						_this.$toast(json.error.message, 'danger');
					}
				});
			},
			addMemberHandling() {
				const _this = this;
				const url = "~/member_handling/add?";

				const now = new Date();
				const effective_date = now.toISOString().slice(0, 19).replace('T', ' ');

				let due_date = new Date();
				if (this.obj.package_name === '一个月') {
					due_date.setMonth(due_date.getMonth() + 1);
				} else if (this.obj.package_name === '三个月') {
					due_date.setMonth(due_date.getMonth() + 3);
				} else if (this.obj.package_name === '一年') {
					due_date.setFullYear(due_date.getFullYear() + 1);
				}
				due_date = due_date.toISOString().slice(0, 19).replace('T', ' ');

				const param = {
					package_name: this.obj.package_name,
					price: this.obj.price,
					pay_state: "已支付",
					pay_type: "在线支付",     // 可以根据你的支付tab切换动态传
					user: this.$store.state.user.user_id, // 当前登录用户ID
					effective_date: effective_date,
					due_date: due_date,
					member_account: this.$store.state.user.username || "", // 如果有的话
				};

				this.$post(url, param, function (json, status) {
					console.log("会员办理记录添加结果：", json);
					if (json.result) {
						_this.$toast('会员办理记录已保存！', 'success');
					} else if (json.error) {
						_this.$toast(json.error.message, 'danger');
					}
				});
				// 支付成功后，更新 registered_user 表的 member_or_not 字段为“是”
				const userId = this.$store.state.user.user_id;
				const updateUrl = "~/registered_user/set?user_id=" + userId;
				const updateParam = { member_or_not: "是" };

				this.$post(updateUrl, updateParam, function (json, status) {
					if (json.result) {
						console.log("registered_user 表已更新为会员");
					} else if (json.error) {
						console.error("更新 registered_user 失败:", json.error.message);
					}
				});

			},
			addMember() {
				const now = new Date();

				let expiration = new Date(now);
				if (this.obj.package_name === '一个月') {
					expiration.setMonth(expiration.getMonth() + 1);
				} else if (this.obj.package_name === '三个月') {
					expiration.setMonth(expiration.getMonth() + 3);
				} else if (this.obj.package_name === '一年') {
					expiration.setFullYear(expiration.getFullYear() + 1);
				}

				const param = {
					user_id: this.$store.state.user.user_id,
					membership_type: this.obj.package_name,
					expiration_time: expiration.toISOString().slice(0, 19).replace('T', ' '),
					examine_state: "已通过",
					create_time: now.toISOString().slice(0, 19).replace('T', ' '),
					update_time: now.toISOString().slice(0, 19).replace('T', ' ')
				};

				this.$post("~/member/add?", param, (res) => {
					if (res.result) {
						console.log("会员信息写入 member 表成功");
					} else {
						console.error("写入 member 表失败：", res.error.message);
						this.$toast(res.error.message, 'danger');
					}
				});
			}




		},
		created() {
			setTimeout(() => {
			}, 1000);
		},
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
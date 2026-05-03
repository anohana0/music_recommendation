<template>
	<el-main class="bg edit_wrap">
		<el-form ref="form" :model="form" status-icon label-width="120px" v-if="is_view()">
			<el-col v-if="user_group === '管理员' || $check_field('get','music_name') || $check_field('add','music_name') || $check_field('set','music_name')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="音乐名称" prop="music_name">
					<el-input id="music_name" v-model="form['music_name']" placeholder="请输入音乐名称"
							  v-if="user_group === '管理员' || (form['member_music_library_id'] && $check_field('set','music_name')) || (!form['member_music_library_id'] && $check_field('add','music_name'))" :disabled="disabledObj['music_name_isDisabled']"></el-input>
					<div v-else-if="$check_field('get','music_name')">{{form['music_name']}}</div>
				</el-form-item>
			</el-col>
			<el-col v-if="user_group === '管理员' || $check_field('get','singer') || $check_field('add','singer') || $check_field('set','singer')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="歌手" prop="singer">
					<el-select id="singer" v-model="form['singer']"
						v-if="user_group === '管理员' || (form['member_music_library_id'] && $check_field('set','singer')) || (!form['member_music_library_id'] && $check_field('add','singer'))">
						<el-option v-for="o in list_singer" :key="o['singer']" :label="o['singer']"
							:value="o['singer']">
						</el-option>
					</el-select>
					<div v-else-if="$check_field('get','singer')">{{form['singer']}}</div>
				</el-form-item>
			</el-col>
			<el-col v-if="user_group === '管理员' || $check_field('get','audio_frequency') || $check_field('add','audio_frequency') || $check_field('set','audio_frequency')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="音频" prop="audio_frequency">
					<el-upload v-if="user_group === '管理员' || (form['member_music_library_id'] && $check_field('set','audio_frequency')) || (!form['member_music_library_id'] && $check_field('add','audio_frequency'))" class="upload-demo" drag
						action="" style="max-width: 300px;width: 100%;" :http-request="upload_audio_frequency" :limit="1" accept="audio/ogg,audio/mp3,audio/wav">
						<i class="el-icon-upload"></i>
						<div class="el-upload__text">将音频拖到此处，或<em>点击上传</em></div>
					</el-upload>
					<div v-else-if="$check_field('get','audio_frequency')">
						<el-button type="primary" @click="download(form['audio_frequency'])">下载<i
								class="el-icon-download el-icon--right"></i></el-button>
					</div>
				</el-form-item>
			</el-col>
			<el-col v-if="user_group === '管理员' || $check_field('get','issue_date') || $check_field('add','issue_date') || $check_field('set','issue_date')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="发行日期" prop="issue_date">
					<el-date-picker :disabled="disabledObj['issue_date_isDisabled']" v-if="user_group === '管理员' || (form['member_music_library_id'] && $check_field('set','issue_date')) || (!form['member_music_library_id'] && $check_field('add','issue_date'))" id="issue_date"
						v-model="form['issue_date']" type="date" placeholder="选择日期">
					</el-date-picker>
					<div v-else-if="$check_field('get','issue_date')">{{form['issue_date']}}</div>
				</el-form-item>
			</el-col>
			<el-col v-if="user_group === '管理员' || $check_field('get','music_category') || $check_field('add','music_category') || $check_field('set','music_category')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="音乐类别" prop="music_category">
					<el-select id="music_category" v-model="form['music_category']"
						v-if="user_group === '管理员' || (form['member_music_library_id'] && $check_field('set','music_category')) || (!form['member_music_library_id'] && $check_field('add','music_category'))">
						<el-option v-for="o in list_music_category" :key="o['music_category']" :label="o['music_category']"
							:value="o['music_category']">
						</el-option>
					</el-select>
					<div v-else-if="$check_field('get','music_category')">{{form['music_category']}}</div>
				</el-form-item>
			</el-col>
			<el-col v-if="user_group === '管理员' || $check_field('get','cover') || $check_field('add','cover') || $check_field('set','cover')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="封面" prop="cover">
					<el-upload :disabled="disabledObj['cover_isDisabled']" id="cover" class="avatar-uploader" drag
						accept="image/gif, image/jpeg, image/png, image/jpg" action="" :http-request="upload_cover"
						:show-file-list="false" v-if="user_group === '管理员' || (form['member_music_library_id'] && $check_field('set','cover')) || (!form['member_music_library_id'] && $check_field('add','cover'))">
						<img v-if="form['cover']" :src="$fullUrl(form['cover'])" class="avatar">
						<i v-else class="el-icon-plus avatar-uploader-icon"></i>
					</el-upload>
					<el-image v-else-if="$check_field('get','cover')" style="width: 100px; height: 100px"
						:src="$fullUrl(form['cover'])" :preview-src-list="[$fullUrl(form['cover'])]">
						<div slot="error" class="image-slot">
							<img src="../../../public/img/error.png" style="width: 90px; height: 90px" />
						</div>
					</el-image>
				</el-form-item>
			</el-col>
			<el-col v-if="user_group === '管理员' || $check_field('get','details') || $check_field('add','details') || $check_field('set','details')" :xs="24" :sm="24" :lg="24" class="el_form_editor_warp">
				<el-form-item label="详情" prop="details">
					<quill-editor v-model.number="form['details']"
						v-if="user_group === '管理员' || (form['member_music_library_id'] && $check_field('set','details')) || (!form['member_music_library_id'] && $check_field('add','details')) ">
					</quill-editor>
					<div v-else-if="$check_field('get','details')" v-html="form['details']"></div>
				</el-form-item>
			</el-col>
			<el-col :xs="24" :sm="12" :lg="8" class="el_form_btn_warp">
				<el-form-item>
					<el-button type="primary" @click="submit()">提交</el-button>
					<el-button @click="cancel()">取消</el-button>
				</el-form-item>
			</el-col>

		</el-form>
	</el-main>
</template>

<script>
	import mixin from "@/mixins/page.js";

	export default {
		mixins: [mixin],
		data() {
			return {
				field: "member_music_library_id",
				url_add: "~/member_music_library/add?",
				url_set: "~/member_music_library/set?",
				url_get_obj: "~/member_music_library/get_obj?",
				url_upload: "~/member_music_library/upload?",

				query: {
					"member_music_library_id": 0,
				},

				form: {
					"music_name":'', // 音乐名称
					"singer":'', // 歌手
					"audio_frequency":'', // 音频
					"issue_date":'', // 发行日期
					"music_category":'', // 音乐类别
					"cover":'', // 封面
					"details":'', // 详情
					"member_music_library_id": 0, // ID

				},
				disabledObj:{
					"music_name_isDisabled": false,
					"singer_isDisabled": false,
					"audio_frequency_isDisabled": false,
					"issue_date_isDisabled": false,
					"music_category_isDisabled": false,
					"cover_isDisabled": false,
					"details_isDisabled": false,
				},
				//歌手选项列表
				list_singer: [],
				//音乐类别选项列表
				list_music_category: [],
			}
		},
		methods: {
			/**
			 * 获取歌手列表
			 */
			async get_list_singer() {
				var json = await this.$get("~/singer_management/get_list?");
				if(json.result && json.result.list){
					this.list_singer = json.result.list;
				}
				else if(json.error){
					console.error(json.error);
				}
			},
			/**
			 * 上传音频
			 * @param {Object} param音频参数
			 */
			upload_audio_frequency(param){
				this.uploadFile(param.file, "audio_frequency");
			},
			/**
			 * 获取音乐类别列表
			 */
			async get_list_music_category() {
				var json = await this.$get("~/music_classification/get_list?");
				if(json.result && json.result.list){
					this.list_music_category = json.result.list;
				}
				else if(json.error){
					console.error(json.error);
				}
			},
			/**
			 * 上传封面
			 * @param {Object} param图片参数
			 */
			upload_cover(param){
				this.uploadFile(param.file, "cover");
			},

			/**
			 * 获取对象之前
			 * @param {Object} param
			 */
			get_obj_before(param) {
				var form = "";
				if(this.form && form){
					Object.keys(this.form).forEach(key => {
						Object.keys(form).forEach(dbKey => {
							// if(dbKey === "charging_standard"){
							// 	this.form['charging_rules'] = form[dbKey];
							// 	this.disabledObj['charging_rules_isDisabled'] = true;
							// };
							if(key === dbKey){
								this.disabledObj[key+'_isDisabled'] = true;
							}
						})
					})
				}
        if (this.form["issue_date"].indexOf("-")===-1){
          this.form["issue_date"] = this.$toTime(parseInt(this.form["issue_date"]),"yyyy-MM-dd")
        }
				$.db.del("form");
				return param;
			},

			/**
			 * 获取对象之后
			 * @param {Object} json
			 * @param {Object} func
			 */
			get_obj_after(json, func){
        if(this.form["issue_date"]=="0000-00-00"){
          this.form["issue_date"] = null;
        }
				if(parseInt(this.form["issue_date"]) > 9999){
					this.form["issue_date"] = this.$toTime(parseInt(this.form["issue_date"]),"yyyy-MM-dd")
				}
			},

			is_view(){
				var bl = this.user_group == "管理员";

				if(!bl){
					bl = this.$check_action('/member_music_library/table','add');
					console.log(bl ? "你有表格添加权限视作有添加权限" : "你没有表格添加权限");
				}
				if(!bl){
					bl = this.$check_action('/member_music_library/table','set');
					console.log(bl ? "你有表格添加权限视作有修改权限" : "你没有表格修改权限");
				}
				if(!bl){
					bl = this.$check_action('/member_music_library/view','add');
					console.log(bl ? "你有视图添加权限视作有添加权限" : "你没有视图添加权限");
				}
				if(!bl){
					bl = this.$check_action('/member_music_library/view','set');
					console.log(bl ? "你有视图修改权限视作有修改权限" : "你没有视图修改权限");
				}
				if(!bl){
					bl = this.$check_action('/member_music_library/view','get');
					console.log(bl ? "你有视图查询权限视作有查询权限" : "你没有视图查询权限");
				}

				console.log(bl ? "具有当前页面的查看权，请注意这不代表你有字段的查看权" : "无权查看当前页，请注意即便有字段查询权限没有页面查询权限也不行");

				return bl;
			},
			/**
			 * 上传文件
			 * @param {Object} param
			 */
			uploadimg(param) {
				this.uploadFile(param.file, "avatar");
			},

		},
		created() {
			this.get_list_singer();
			this.get_list_music_category();
		},
	}
</script>

<style>
	.avatar-uploader .el-upload {
		border: 1px dashed #d9d9d9;
		border-radius: 6px;
		cursor: pointer;
		position: relative;
		overflow: hidden;
	}

	.avatar-uploader .el-upload:hover {
		border-color: #409EFF;
	}

	.avatar-uploader-icon {
		font-size: 28px;
		color: #8c939d;
		width: 178px;
		height: 178px;
		line-height: 178px;
		text-align: center;
	}

	.avatar {
		width: 178px;
		height: 178px;
		display: block;
	}
</style>

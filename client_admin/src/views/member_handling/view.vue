<template>
	<el-main class="bg edit_wrap">
	  <el-form label-width="120px" v-if="form">
		<el-form-item label="套餐名称">
		  <span>{{ form.package_name }}</span>
		</el-form-item>
		<el-form-item label="价格">
		  <span>{{ form.price }} 元</span>
		</el-form-item>
		<el-form-item label="会员账号">
		  <span>{{ get_user_info(form.user) }}</span>
		</el-form-item>
		<el-form-item label="办理时间">
		  <span>{{ $toTime(form.effective_date, "yyyy-MM-dd hh:mm:ss") }}</span>
		</el-form-item>
		<el-form-item label="失效时间">
		  <span>{{ $toTime(form.due_date, "yyyy-MM-dd hh:mm:ss") }}</span>
		</el-form-item>
	  </el-form>
	</el-main>
  </template>
  
  <script>
  import mixin from "@/mixins/page.js";
  
  export default {
	mixins: [mixin],
	data() {
	  return {
		url_get_obj: "~/member_handling/get_obj?",
		field: "member_handling_id",
		form: null
	  };
	},
	methods: {
	  async getForm() {
		const json = await this.$get(this.url_get_obj, {
		  member_handling_id: this.$route.query.member_handling_id
		});
		if (json.result && json.result.obj) {
		  this.form = json.result.obj;
		}
	  },
	  get_user_info(id) {
		// 简化版，id映射成用户昵称，实际你可以按之前的user列表查询映射
		return id || '-';
	  }
	},
	created() {
	  this.getForm();
	}
  };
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

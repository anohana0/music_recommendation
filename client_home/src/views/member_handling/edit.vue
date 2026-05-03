<template>
	<div class="diy_edit page_member_handling" id="member_handling_edit">
		<div class='warp'>
			<div class='container'>
				<div class='row diy_edit_content_box'>
					<div v-if="$check_field('set','package_name') || $check_field('add','package_name') || $check_field('get','package_name')" class="form-item col-12 col-md-6">
						<div class="diy_title">
							<span>套餐名称:
							</span>
						</div>
						<!-- 文本 -->
						<div class="diy_field diy_text">
							<input type="text" id="form_package_name" v-model="form['package_name']" placeholder="请输入套餐名称" v-if="(form['package_name'] && $check_field('set','package_name')) || (!form['package_name'] && $check_field('add','package_name'))"  :disabled="disabledObj['package_name_isDisabled']"/>
							<span v-else-if="$check_field('get','package_name')">{{ form[''] }}</span>
						</div>
					</div>
					<div v-if="$check_field('set','price') || $check_field('add','price') || $check_field('get','price')" class="form-item col-12 col-md-6">
						<div class="diy_title">
							<span>价格:
							</span>
						</div>
						<!-- 文本 -->
						<div class="diy_field diy_text">
							<input type="text" id="form_price" v-model="form['price']" placeholder="请输入价格" v-if="(form['price'] && $check_field('set','price')) || (!form['price'] && $check_field('add','price'))"  :disabled="disabledObj['price_isDisabled']"/>
							<span v-else-if="$check_field('get','price')">{{ form[''] }}</span>
						</div>
					</div>
					<div v-if="$check_field('set','user') || $check_field('add','user') || $check_field('get','user')" class="form-item col-12 col-md-6">
						<div class="diy_title">
							<span>用户:
							</span>
						</div>
						<div class="diy_field diy_down">
							<select id="form_user" :disabled="disabledObj['user_isDisabled']" v-model="form['user']" v-if="(form['user'] && $check_field('set','user')) || (!form['user'] && $check_field('add','user'))" >
								<option v-for="o in list_user_user" :value="o['user_id']">
									{{o['nickname'] + '-' + o['username']}}
								</option>
							</select>
							<span v-else-if="$check_field('get','user')">{{ form['user'] }}</span>
						</div>
					</div>
					<div v-if="$check_field('set','member_account') || $check_field('add','member_account') || $check_field('get','member_account')" class="form-item col-12 col-md-6">
						<div class="diy_title">
							<span>会员账号:
							</span>
						</div>
						<!-- 文本 -->
						<div class="diy_field diy_text">
							<input type="text" id="form_member_account" v-model="form['member_account']" placeholder="请输入会员账号" v-if="(form['member_account'] && $check_field('set','member_account')) || (!form['member_account'] && $check_field('add','member_account'))"  :disabled="disabledObj['member_account_isDisabled']"/>
							<span v-else-if="$check_field('get','member_account')">{{ form[''] }}</span>
						</div>
					</div>
					<div v-if="$check_field('set','initial_password') || $check_field('add','initial_password') || $check_field('get','initial_password')" class="form-item col-12 col-md-6">
						<div class="diy_title">
							<span>初始密码:
							</span>
						</div>
						<!-- 文本 -->
						<div class="diy_field diy_text">
							<input type="text" id="form_initial_password" v-model="form['initial_password']" placeholder="请输入初始密码" v-if="(form['initial_password'] && $check_field('set','initial_password')) || (!form['initial_password'] && $check_field('add','initial_password'))"  :disabled="disabledObj['initial_password_isDisabled']"/>
							<span v-else-if="$check_field('get','initial_password')">{{ form[''] }}</span>
						</div>
					</div>
					<div v-if="$check_field('set','effective_date') || $check_field('add','effective_date') || $check_field('get','effective_date')" class="form-item col-12 col-md-6">
						<div class="diy_title">
							<span>生效日期:
							</span>
						</div>
						<!-- 文本 -->
						<div class="diy_field diy_text">
							<input type="text" id="form_effective_date" v-model="form['effective_date']" placeholder="请输入生效日期" v-if="(form['effective_date'] && $check_field('set','effective_date')) || (!form['effective_date'] && $check_field('add','effective_date'))"  :disabled="disabledObj['effective_date_isDisabled']"/>
							<span v-else-if="$check_field('get','effective_date')">{{ form[''] }}</span>
						</div>
					</div>
					<div v-if="$check_field('set','due_date') || $check_field('add','due_date') || $check_field('get','due_date')" class="form-item col-12 col-md-6">
						<div class="diy_title">
							<span>到期日期:
							</span>
						</div>
						<!-- 文本 -->
						<div class="diy_field diy_text">
							<input type="text" id="form_due_date" v-model="form['due_date']" placeholder="请输入到期日期" v-if="(form['due_date'] && $check_field('set','due_date')) || (!form['due_date'] && $check_field('add','due_date'))"  :disabled="disabledObj['due_date_isDisabled']"/>
							<span v-else-if="$check_field('get','due_date')">{{ form[''] }}</span>
						</div>
					</div>
					<div v-if="$check_field('set','contact_number') || $check_field('add','contact_number') || $check_field('get','contact_number')" class="form-item col-12 col-md-6">
						<div class="diy_title">
							<span>联系电话:
							</span>
						</div>
						<!-- 文本 -->
						<div class="diy_field diy_text">
							<input type="text" id="form_contact_number" v-model="form['contact_number']" placeholder="请输入联系电话" v-if="(form['contact_number'] && $check_field('set','contact_number')) || (!form['contact_number'] && $check_field('add','contact_number'))"  :disabled="disabledObj['contact_number_isDisabled']"/>
							<span v-else-if="$check_field('get','contact_number')">{{ form[''] }}</span>
						</div>
					</div>
				</div>
				<div class="diy_edit_submit_box row">
					<div class="col-12">
						<div class="btn_box">
							<button class="btn_submit" @click="submit()">提交</button>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
</template>

<script>
	import mixin from "@/mixins/page.js";
	export default {
		mixins: [mixin],
		components: {},
		data() {
			return {
				url_get_obj: "~/member_handling/get_obj?",
				url_add: "~/member_handling/add?",
				url_set: "~/member_handling/set?",

				// 登录权限
				oauth: {
					"signIn": true,
					"user_group": []
				},

				// 查询条件
				query: {
					"package_name": "",
					"price": "",
					"user": 0,
					"member_account": "",
					"initial_password": "",
					"effective_date": "",
					"due_date": "",
					"contact_number": "",
					"member_handling_id": 0,
				},

				obj: {
					"package_name":'', // 套餐名称
					"price":'', // 价格
					"user": 0, // 用户
					"member_account":'', // 会员账号
					"initial_password":'', // 初始密码
					"effective_date":'', // 生效日期
					"due_date":'', // 到期日期
					"contact_number":'', // 联系电话
					"member_handling_id": 0,
				},

				// 表单字段
				form: {
					"package_name":'', // 套餐名称
					"price":'', // 价格
					"user": 0, // 用户
					"member_account":'', // 会员账号
					"initial_password":'', // 初始密码
					"effective_date":'', // 生效日期
					"due_date":'', // 到期日期
					"contact_number":'', // 联系电话
					"member_handling_id": 0,
				},
				disabledObj:{
					"package_name_isDisabled": false,
					"price_isDisabled": false,
					"user_isDisabled": false,
					"member_account_isDisabled": false,
					"initial_password_isDisabled": false,
					"effective_date_isDisabled": false,
					"due_date_isDisabled": false,
					"contact_number_isDisabled": false,
				},
				// 用户列表
				list_user_user: [],

				// ID字段
				field: "member_handling_id",
			}
		},
		methods: {
			/**
			 * 获取注册用户用户列表
			 */
			async get_list_user_user() {
				// if(this.user_group !== "管理员" && this.form["user"] === 0) {
				//     this.form["user"] = this.user.user_id;
				// }
				var json = await this.$get("~/user/get_list?user_group=注册用户");
				if(json.result && json.result.list){
					this.list_user_user = json.result.list;
				}
				else if(json.error){
					console.error(json.error);
				}
			},
			async get_user_session_user(){
				var _this = this;
				var json = await this.$get("~/user_group/get_obj?name=注册用户");
				if(json.result && json.result.obj){
					var source_table = json.result.obj.source_table;
					var user_id = _this.$store.state.user.user_id;
					if (user_id){
						var url = "~/"+source_table+"/get_obj?"
						this.$get(url, {"user_id":_this.$store.state.user.user_id}, function(res) {
							if (res.result && res.result.obj) {
								var arr = []
								for (let key in res.result.obj) {
									arr.push(key)
								}
								var arrForm = []
								for (let key in _this.form) {
									arrForm.push(key)
								}
								_this.form["user"] = user_id
								_this.disabledObj['user' + '_isDisabled'] = true
								for (var i=0;i<arr.length;i++){
                  if (arr[i]!=='examine_state' && arr[i]!=='examine_reply') {
                    for (var j = 0; j < arrForm.length; j++) {
                      if (arr[i] === arrForm[j]) {
                        if (arr[i] !== "user") {
                          _this.form[arrForm[j]] = res.result.obj[arr[i]]
                          _this.disabledObj[arrForm[j] + '_isDisabled'] = true
                          break;
                        }
                      }
                    }
                  }
								}
							}
						});
					}
				}
				else if(json.error){
					console.error(json.error);
				}
			},

			/**
			 * 修改文件
			 * @param { Object } files 上传文件对象
			 * @param { String } str 表单的属性名
			 */
			change_file(files, str) {
				var form = new FormData();
				form.append("file", files[0]);
				this.$post("~/member_handling/upload?", form, (res) => {
					if (res.result) {
						this.form[str] = res.result.url;
					} else if (res.error) {
						this.$toast(res.error.message);
					}
				});
			},

			/**
			 * 获取对象后获取缓存表单
			 * @param {Object} json
			 * @param {Object} func
			 */
			get_obj_before(param){
				var form = $.db.get("form");
				// if (form) {
        //   delete(form.examine_state)
        //   delete(form.examine_reply)
        //   this.obj = $.push(this.obj ,form);
				// 	this.form = $.push(this.form ,form);
				// }
				// var arr = []
				// for (let key in form) {
				// 	arr.push(key)
				// }
				// for (var i=0;i<arr.length;i++){
				// 	this.disabledObj[arr[i] + '_isDisabled'] = true
				// }
        if (form) {
          var arr = []
          for (let key in form) {
            arr.push(key)
          }
          var arrForm = []
          for (let key in this.form) {
            arrForm.push(key)
          }
          for (var i=0;i<arr.length;i++){
            if (arr[i]!=='examine_state' && arr[i]!=='examine_reply') {
              for (var j = 0; j < arrForm.length; j++) {
                if (arrForm[j] === arr[i]) {
                  this.form[arrForm[j]] = form[arr[i]]
                  this.obj[arrForm[j]] = form[arr[i]]
                  this.disabledObj[arrForm[j] + '_isDisabled'] = true
                  break;
                }
              }
            }
          }
        }

        $.db.del("form");
				return param;
			},

			/**
			 * 获取对象后获取缓存表单
			 * @param {Object} json
			 * @param {Object} func
			 */
			get_obj_after(json ,func){
				// var form = $.db.get("form");
				// var obj = Object.assign({} ,form ,this.obj);
				// if (obj) {
        //   delete(obj.examine_state)
        //   delete(obj.examine_reply)
				// 	this.obj = $.push(this.obj ,obj);
				// }
				// if (form) {
        //   delete(form.examine_state)
        //   delete(form.examine_reply)
				// 	this.form = $.push(this.form ,form);
				// }
				if(func){
					func(json);
				}
			},

		},
		created() {
			this.get_user_session_user();
			this.get_list_user_user();
		},
	}
</script>

<style>
</style>

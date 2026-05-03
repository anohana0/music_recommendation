<template>
  <div class="page_search">
	<div class="warp">
	  <div class="container">
		<div class="row">
		  <div class="col-12">
			<div class="card_result_search">
			  <div class="title">搜索结果</div>
				<!-- 文章搜索结果 -->
			  <list_result_search
				:list="result_article"
				title="音乐资讯"
				source_table="article"
			  ></list_result_search>
				<!-- 论坛搜索结果 -->
			  <list_result_search
				:list="result_forum"
				title="校园超话"
				source_table="forum"
			  ></list_result_search>
			  <list_result_search
				v-if="$check_action('/registered_user/list', 'get')"
				:list="result_registered_user_gender"
				title="注册用户性别"
				source_table="registered_user"
			  ></list_result_search>
			  <list_result_search
				v-if="$check_action('/registered_user/list', 'get')"
				:list="result_registered_user_member_or_not"
				title="注册用户是否会员"
				source_table="registered_user"
			  ></list_result_search>
			  <list_result_search
				v-if="$check_action('/music_classification/list', 'get')"
				:list="result_music_classification_music_category"
				title="音乐分类音乐类别"
				source_table="music_classification"
			  ></list_result_search>
			  <list_result_search
				v-if="$check_action('/singer_management/list', 'get')"
				:list="result_singer_management_singer"
				title="歌手管理歌手"
				source_table="singer_management"
			  ></list_result_search>
			  <list_result_search
				v-if="$check_action('/music_library/list', 'get')"
				:list="result_music_library_music_name"
				title="音乐库音乐名称"
				source_table="music_library"
			  ></list_result_search>
			  <list_result_search
				v-if="$check_action('/music_library/list', 'get')"
				:list="result_music_library_music_category"
				title="音乐库音乐类别"
				source_table="music_library"
			  ></list_result_search>
			  <list_result_search
				v-if="$check_action('/music_library/list', 'get')"
				:list="result_music_library_singer"
				title="音乐库歌手"
				source_table="music_library"
			  ></list_result_search>
			  <list_result_search
				v-if="$check_action('/membership_package/list', 'get')"
				:list="result_membership_package_package_name"
				title="会员套餐套餐名称"
				source_table="membership_package"
			  ></list_result_search>
			  <list_result_search
				v-if="$check_action('/member_handling/list', 'get')"
				:list="result_member_handling_package_name"
				title="会员办理套餐名称"
				source_table="member_handling"
			  ></list_result_search>
			  <list_result_search
				v-if="$check_action('/member_handling/list', 'get')"
				:list="result_member_handling_member_account"
				title="会员办理会员账号"
				source_table="member_handling"
			  ></list_result_search>
			  <list_result_search
				v-if="$check_action('/member_handling/list', 'get')"
				:list="result_member_handling_effective_date"
				title="会员办理生效日期"
				source_table="member_handling"
			  ></list_result_search>
			  <list_result_search
				v-if="$check_action('/member_handling/list', 'get')"
				:list="result_member_handling_due_date"
				title="会员办理到期日期"
				source_table="member_handling"
			  ></list_result_search>
			  <list_result_search
				v-if="$check_action('/member_music_library/list', 'get')"
				:list="result_member_music_library_music_name"
				title="会员乐库音乐名称"
				source_table="member_music_library"
			  ></list_result_search>
			  <list_result_search
				v-if="$check_action('/member_music_library/list', 'get')"
				:list="result_member_music_library_singer"
				title="会员乐库歌手"
				source_table="member_music_library"
			  ></list_result_search>
			  <list_result_search
				v-if="$check_action('/member_music_library/list', 'get')"
				:list="result_member_music_library_music_category"
				title="会员乐库音乐类别"
				source_table="member_music_library"
			  ></list_result_search>
			  <list_result_search
				v-if="$check_action('/member/list', 'get')"
				:list="result_member_expiration_time"
				title="会员到期时间"
				source_table="member"
			  ></list_result_search>
			  <list_result_search
				v-if="$check_action('/member/list', 'get')"
				:list="result_member_membership_type"
				title="会员会员类型"
				source_table="member"
			  ></list_result_search>
			</div>
		  </div>
		</div>
	  </div>
	</div>
  </div>
</template>

<script>
import mixin from "../../mixins/page.js";
import list_result_search from "../../components/diy/list_result_search.vue";

export default {
  mixins: [mixin],
  data() {
	return {
	  "query": {
		word: "",
	  },
	  "result_article": [],
	  "result_forum": [],
			"result_registered_user_gender":[],
			"result_registered_user_member_or_not":[],
			"result_music_classification_music_category":[],
			"result_singer_management_singer":[],
			"result_music_library_music_name":[],
			"result_music_library_music_category":[],
			"result_music_library_singer":[],
			"result_membership_package_package_name":[],
			"result_member_handling_package_name":[],
			"result_member_handling_member_account":[],
			"result_member_handling_effective_date":[],
			"result_member_handling_due_date":[],
			"result_member_music_library_music_name":[],
			"result_member_music_library_singer":[],
			"result_member_music_library_music_category":[],
			"result_member_expiration_time":[],
			"result_member_membership_type":[],
	};
  },
  methods: {
	/**
	 * 获取文章
	 */
	get_article() {
	  this.$get("~/article/get_list?like=0", { page: 1, size: 10, title: this.query.word }, (json) => {
		if (json.result) {
		  this.result_article = json.result.list;
		}
	  });
	},
	/**
	 * 获取校园超话
	 */
	get_forum() {
	  this.$get("~/forum/get_list?like=0", { page: 1, size: 10, title: this.query.word }, (json) => {
		if (json.result) {
		  this.result_forum = json.result.list;
		}
	  });
	},
	/**
	 * 获取gender
	 */
	get_registered_user_gender(){
		this.$get("~/registered_user/get_list?like=0", { page: 1, size: 10, "gender": this.query.word }, (json) => {
		  if (json.result) {
			var result_registered_user_gender = json.result.list;
			result_registered_user_gender.map(o => o.title = o['gender'])
	  			this.result_registered_user_gender = result_registered_user_gender
		 	}
		});
	},
	/**
	 * 获取member_or_not
	 */
	get_registered_user_member_or_not(){
		this.$get("~/registered_user/get_list?like=0", { page: 1, size: 10, "member_or_not": this.query.word }, (json) => {
		  if (json.result) {
			var result_registered_user_member_or_not = json.result.list;
			result_registered_user_member_or_not.map(o => o.title = o['member_or_not'])
	  			this.result_registered_user_member_or_not = result_registered_user_member_or_not
		 	}
		});
	},
	/**
	 * 获取music_category
	 */
	get_music_classification_music_category(){
		this.$get("~/music_classification/get_list?like=0", { page: 1, size: 10, "music_category": this.query.word }, (json) => {
		  if (json.result) {
			var result_music_classification_music_category = json.result.list;
			result_music_classification_music_category.map(o => o.title = o['music_category'])
	  			this.result_music_classification_music_category = result_music_classification_music_category
		 	}
		});
	},
	/**
	 * 获取singer
	 */
	get_singer_management_singer(){
		this.$get("~/singer_management/get_list?like=0", { page: 1, size: 10, "singer": this.query.word }, (json) => {
		  if (json.result) {
			var result_singer_management_singer = json.result.list;
			result_singer_management_singer.map(o => o.title = o['singer'])
	  			this.result_singer_management_singer = result_singer_management_singer
		 	}
		});
	},
	/**
	 * 获取music_name
	 */
	get_music_library_music_name(){
		this.$get("~/music_library/get_list?like=0", { page: 1, size: 10, "music_name": this.query.word }, (json) => {
		  if (json.result) {
			var result_music_library_music_name = json.result.list;
			result_music_library_music_name.map(o => o.title = o['music_name'])
	  			this.result_music_library_music_name = result_music_library_music_name
		 	}
		});
	},
	/**
	 * 获取music_category
	 */
	get_music_library_music_category(){
		this.$get("~/music_library/get_list?like=0", { page: 1, size: 10, "music_category": this.query.word }, (json) => {
		  if (json.result) {
			var result_music_library_music_category = json.result.list;
			result_music_library_music_category.map(o => o.title = o['music_category'])
	  			this.result_music_library_music_category = result_music_library_music_category
		 	}
		});
	},
	/**
	 * 获取singer
	 */
	get_music_library_singer(){
		this.$get("~/music_library/get_list?like=0", { page: 1, size: 10, "singer": this.query.word }, (json) => {
		  if (json.result) {
			var result_music_library_singer = json.result.list;
			result_music_library_singer.map(o => o.title = o['singer'])
	  			this.result_music_library_singer = result_music_library_singer
		 	}
		});
	},
	/**
	 * 获取package_name
	 */
	get_membership_package_package_name(){
		this.$get("~/membership_package/get_list?like=0", { page: 1, size: 10, "package_name": this.query.word }, (json) => {
		  if (json.result) {
			var result_membership_package_package_name = json.result.list;
			result_membership_package_package_name.map(o => o.title = o['package_name'])
	  			this.result_membership_package_package_name = result_membership_package_package_name
		 	}
		});
	},
	/**
	 * 获取package_name
	 */
	get_member_handling_package_name(){
		this.$get("~/member_handling/get_list?like=0", { page: 1, size: 10, "package_name": this.query.word }, (json) => {
		  if (json.result) {
			var result_member_handling_package_name = json.result.list;
			result_member_handling_package_name.map(o => o.title = o['package_name'])
	  			this.result_member_handling_package_name = result_member_handling_package_name
		 	}
		});
	},
	/**
	 * 获取member_account
	 */
	get_member_handling_member_account(){
		this.$get("~/member_handling/get_list?like=0", { page: 1, size: 10, "member_account": this.query.word }, (json) => {
		  if (json.result) {
			var result_member_handling_member_account = json.result.list;
			result_member_handling_member_account.map(o => o.title = o['member_account'])
	  			this.result_member_handling_member_account = result_member_handling_member_account
		 	}
		});
	},
	/**
	 * 获取effective_date
	 */
	get_member_handling_effective_date(){
		this.$get("~/member_handling/get_list?like=0", { page: 1, size: 10, "effective_date": this.query.word }, (json) => {
		  if (json.result) {
			var result_member_handling_effective_date = json.result.list;
			result_member_handling_effective_date.map(o => o.title = o['effective_date'])
	  			this.result_member_handling_effective_date = result_member_handling_effective_date
		 	}
		});
	},
	/**
	 * 获取due_date
	 */
	get_member_handling_due_date(){
		this.$get("~/member_handling/get_list?like=0", { page: 1, size: 10, "due_date": this.query.word }, (json) => {
		  if (json.result) {
			var result_member_handling_due_date = json.result.list;
			result_member_handling_due_date.map(o => o.title = o['due_date'])
	  			this.result_member_handling_due_date = result_member_handling_due_date
		 	}
		});
	},
	/**
	 * 获取music_name
	 */
	get_member_music_library_music_name(){
		this.$get("~/member_music_library/get_list?like=0", { page: 1, size: 10, "music_name": this.query.word }, (json) => {
		  if (json.result) {
			var result_member_music_library_music_name = json.result.list;
			result_member_music_library_music_name.map(o => o.title = o['music_name'])
	  			this.result_member_music_library_music_name = result_member_music_library_music_name
		 	}
		});
	},
	/**
	 * 获取singer
	 */
	get_member_music_library_singer(){
		this.$get("~/member_music_library/get_list?like=0", { page: 1, size: 10, "singer": this.query.word }, (json) => {
		  if (json.result) {
			var result_member_music_library_singer = json.result.list;
			result_member_music_library_singer.map(o => o.title = o['singer'])
	  			this.result_member_music_library_singer = result_member_music_library_singer
		 	}
		});
	},
	/**
	 * 获取music_category
	 */
	get_member_music_library_music_category(){
		this.$get("~/member_music_library/get_list?like=0", { page: 1, size: 10, "music_category": this.query.word }, (json) => {
		  if (json.result) {
			var result_member_music_library_music_category = json.result.list;
			result_member_music_library_music_category.map(o => o.title = o['music_category'])
	  			this.result_member_music_library_music_category = result_member_music_library_music_category
		 	}
		});
	},
	/**
	 * 获取expiration_time
	 */
	get_member_expiration_time(){
		this.$get("~/member/get_list?like=0", { page: 1, size: 10, "expiration_time": this.query.word }, (json) => {
		  if (json.result) {
			var result_member_expiration_time = json.result.list;
			result_member_expiration_time.map(o => o.title = o['expiration_time'])
	  			this.result_member_expiration_time = result_member_expiration_time
		 	}
		});
	},
	/**
	 * 获取membership_type
	 */
	get_member_membership_type(){
		this.$get("~/member/get_list?like=0", { page: 1, size: 10, "membership_type": this.query.word }, (json) => {
		  if (json.result) {
			var result_member_membership_type = json.result.list;
			result_member_membership_type.map(o => o.title = o['membership_type'])
	  			this.result_member_membership_type = result_member_membership_type
		 	}
		});
	},

  },
  components: { list_result_search },
	created(){
    this.query.word = this.$route.query.word || "";
  },
  mounted() {
	this.get_article();
	this.get_forum();
		this.get_registered_user_gender();
		this.get_registered_user_member_or_not();
		this.get_music_classification_music_category();
		this.get_singer_management_singer();
		this.get_music_library_music_name();
		this.get_music_library_music_category();
		this.get_music_library_singer();
		this.get_membership_package_package_name();
		this.get_member_handling_package_name();
		this.get_member_handling_member_account();
		this.get_member_handling_effective_date();
		this.get_member_handling_due_date();
		this.get_member_music_library_music_name();
		this.get_member_music_library_singer();
		this.get_member_music_library_music_category();
		this.get_member_expiration_time();
		this.get_member_membership_type();
  },
  watch: {
	$route() {
	  $.push(this.query, this.$route.query);
	  this.get_article();
	  this.get_forum();
	  this.get_registered_user_gender();
	  this.get_registered_user_member_or_not();
	  this.get_music_classification_music_category();
	  this.get_singer_management_singer();
	  this.get_music_library_music_name();
	  this.get_music_library_music_category();
	  this.get_music_library_singer();
	  this.get_membership_package_package_name();
	  this.get_member_handling_package_name();
	  this.get_member_handling_member_account();
	  this.get_member_handling_effective_date();
	  this.get_member_handling_due_date();
	  this.get_member_music_library_music_name();
	  this.get_member_music_library_singer();
	  this.get_member_music_library_music_category();
	  this.get_member_expiration_time();
	  this.get_member_membership_type();
	},
  },
};
</script>

<style scoped>
.card_search {
  text-align: center;
}
.card_result_search>.title {
  text-align: center;
  padding: 10px 0;
}
</style>

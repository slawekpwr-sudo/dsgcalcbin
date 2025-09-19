.class Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$3;
.super Ljava/lang/Object;
.source "GroupMemberListActivity.java"

# interfaces
.implements Lme/kareluo/ui/OptionMenuView$OnOptionMenuClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->processUserTap(Landroid/view/View;Lcom/yanhua/femv2/model/tech/UserInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;

.field final synthetic val$loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

.field final synthetic val$userInfo:Lcom/yanhua/femv2/model/tech/UserInfo;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;Lcom/yanhua/femv2/model/tech/UserInfo;Lcom/yanhua/femv2/model/tech/LoginInfo;)V
    .locals 0

    .line 191
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$3;->val$userInfo:Lcom/yanhua/femv2/model/tech/UserInfo;

    iput-object p3, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$3;->val$loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOptionMenuClick(ILme/kareluo/ui/OptionMenu;)Z
    .locals 3

    .line 194
    invoke-virtual {p2}, Lme/kareluo/ui/OptionMenu;->getTitle()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    const/4 v0, 0x0

    .line 196
    :goto_0
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->access$200(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;)[Ljava/lang/String;

    move-result-object v1

    array-length v1, v1

    if-ge v0, v1, :cond_1

    .line 197
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->access$200(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;)[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move p2, v0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    packed-switch p2, :pswitch_data_0

    goto/16 :goto_2

    .line 229
    :pswitch_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;

    .line 230
    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->access$400(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;)I

    move-result p2

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$3;->val$userInfo:Lcom/yanhua/femv2/model/tech/UserInfo;

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserInfo;->getUserId()I

    move-result v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$3;->val$loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v1

    const-string v2, "RemoveGroupMember"

    .line 229
    invoke-static {p1, v2, p2, v0, v1}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->access$700(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;Ljava/lang/String;III)V

    goto/16 :goto_2

    .line 225
    :pswitch_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;

    .line 226
    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->access$400(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;)I

    move-result p2

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$3;->val$userInfo:Lcom/yanhua/femv2/model/tech/UserInfo;

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserInfo;->getUserId()I

    move-result v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$3;->val$loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v1

    const-string v2, "LiftConfinedGroupMember"

    .line 225
    invoke-static {p1, v2, p2, v0, v1}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->access$700(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;Ljava/lang/String;III)V

    goto/16 :goto_2

    .line 221
    :pswitch_2
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;

    .line 222
    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->access$400(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;)I

    move-result p2

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$3;->val$userInfo:Lcom/yanhua/femv2/model/tech/UserInfo;

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserInfo;->getUserId()I

    move-result v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$3;->val$loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v1

    const-string v2, "ConfinedGroupMember"

    .line 221
    invoke-static {p1, v2, p2, v0, v1}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->access$700(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;Ljava/lang/String;III)V

    goto :goto_2

    .line 217
    :pswitch_3
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;

    .line 218
    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->access$400(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;)I

    move-result p2

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$3;->val$userInfo:Lcom/yanhua/femv2/model/tech/UserInfo;

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserInfo;->getUserId()I

    move-result v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$3;->val$loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v1

    const-string v2, "LiftBanGroupMember"

    .line 217
    invoke-static {p1, v2, p2, v0, v1}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->access$700(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;Ljava/lang/String;III)V

    goto :goto_2

    .line 213
    :pswitch_4
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;

    .line 214
    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->access$400(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;)I

    move-result p2

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$3;->val$userInfo:Lcom/yanhua/femv2/model/tech/UserInfo;

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserInfo;->getUserId()I

    move-result v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$3;->val$loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v1

    const-string v2, "BanGroupMember"

    .line 213
    invoke-static {p1, v2, p2, v0, v1}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->access$700(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;Ljava/lang/String;III)V

    goto :goto_2

    .line 210
    :pswitch_5
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;

    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$3;->val$userInfo:Lcom/yanhua/femv2/model/tech/UserInfo;

    invoke-static {p1, p2}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->access$600(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;Lcom/yanhua/femv2/model/tech/UserInfo;)V

    goto :goto_2

    .line 207
    :pswitch_6
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;

    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$3;->val$userInfo:Lcom/yanhua/femv2/model/tech/UserInfo;

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/UserInfo;->getUserId()I

    move-result p2

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->access$400(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;)I

    move-result v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$3;->val$loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v1

    invoke-static {p1, p2, v0, v1}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->access$500(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;III)V

    goto :goto_2

    .line 204
    :pswitch_7
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;

    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$3;->val$userInfo:Lcom/yanhua/femv2/model/tech/UserInfo;

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/UserInfo;->getUserId()I

    move-result p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->access$300(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;I)V

    :goto_2
    const/4 p1, 0x1

    return p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

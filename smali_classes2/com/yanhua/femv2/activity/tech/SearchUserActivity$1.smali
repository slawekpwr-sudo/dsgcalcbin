.class Lcom/yanhua/femv2/activity/tech/SearchUserActivity$1;
.super Ljava/lang/Object;
.source "SearchUserActivity.java"

# interfaces
.implements Landroid/widget/SearchView$OnQueryTextListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

.field final synthetic val$searchView:Landroid/widget/SearchView;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/SearchUserActivity;Landroid/widget/SearchView;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$1;->val$searchView:Landroid/widget/SearchView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onQueryTextChange(Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public onQueryTextSubmit(Ljava/lang/String;)Z
    .locals 5

    .line 76
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->hiddenSoftKeyBoard(Landroid/app/Activity;Landroid/view/View;)V

    .line 77
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->hiddenSoftKeyBoard(Landroid/app/Activity;Landroid/view/View;)V

    .line 78
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$1;->val$searchView:Landroid/widget/SearchView;

    invoke-virtual {v0}, Landroid/widget/SearchView;->clearFocus()V

    .line 79
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->access$000(Lcom/yanhua/femv2/activity/tech/SearchUserActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

    const v2, 0x7f100111

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 80
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->access$000(Lcom/yanhua/femv2/activity/tech/SearchUserActivity;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 81
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getUserInfo(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 83
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->access$100(Lcom/yanhua/femv2/activity/tech/SearchUserActivity;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 84
    new-instance v1, Lcom/yanhua/femv2/model/tech/BasicInfo;

    const-string v2, "id"

    .line 85
    invoke-static {v0, v2}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    const-string v3, "nick_name"

    .line 86
    invoke-static {v0, v3}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "avatar"

    .line 87
    invoke-static {v0, v4}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v3, v0}, Lcom/yanhua/femv2/model/tech/BasicInfo;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 88
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->access$100(Lcom/yanhua/femv2/activity/tech/SearchUserActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 89
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->access$200(Lcom/yanhua/femv2/activity/tech/SearchUserActivity;)Lcom/yanhua/femv2/adapter/SearchUserAdapter;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->access$100(Lcom/yanhua/femv2/activity/tech/SearchUserActivity;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/adapter/SearchUserAdapter;->setUserList(Ljava/util/List;)V

    .line 90
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->access$300(Lcom/yanhua/femv2/activity/tech/SearchUserActivity;Ljava/lang/String;)V

    goto :goto_0

    .line 92
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

    const v1, 0x7f1003f9

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->showProcessState(Ljava/lang/String;)V

    .line 93
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->access$300(Lcom/yanhua/femv2/activity/tech/SearchUserActivity;Ljava/lang/String;)V

    :goto_0
    const/4 p1, 0x1

    return p1
.end method

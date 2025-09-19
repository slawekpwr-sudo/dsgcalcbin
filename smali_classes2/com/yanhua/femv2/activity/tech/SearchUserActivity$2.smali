.class Lcom/yanhua/femv2/activity/tech/SearchUserActivity$2;
.super Ljava/lang/Object;
.source "SearchUserActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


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


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/SearchUserActivity;)V
    .locals 0

    .line 106
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 109
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->access$200(Lcom/yanhua/femv2/activity/tech/SearchUserActivity;)Lcom/yanhua/femv2/adapter/SearchUserAdapter;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/yanhua/femv2/adapter/SearchUserAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/tech/BasicInfo;

    .line 110
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->access$400(Lcom/yanhua/femv2/activity/tech/SearchUserActivity;)I

    move-result p2

    if-eqz p2, :cond_1

    const/4 p3, 0x1

    if-eq p2, p3, :cond_0

    goto :goto_0

    .line 112
    :cond_0
    new-instance p2, Landroid/content/Intent;

    iget-object p3, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

    const-class p4, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    invoke-direct {p2, p3, p4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 114
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/BasicInfo;->getUserId()I

    move-result p1

    const-string p3, "user_id_key"

    invoke-virtual {p2, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 115
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 118
    :cond_1
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    const-string p3, "user_info_key"

    .line 119
    invoke-virtual {p2, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 120
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

    const/4 p3, -0x1

    invoke-virtual {p1, p3, p2}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->setResult(ILandroid/content/Intent;)V

    .line 121
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->finish()V

    :goto_0
    return-void
.end method

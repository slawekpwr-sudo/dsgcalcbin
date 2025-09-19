.class Lcom/yanhua/femv2/activity/RongContactListActivity$1;
.super Ljava/lang/Object;
.source "RongContactListActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/RongContactListActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/RongContactListActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/RongContactListActivity;)V
    .locals 0

    .line 89
    iput-object p1, p0, Lcom/yanhua/femv2/activity/RongContactListActivity$1;->this$0:Lcom/yanhua/femv2/activity/RongContactListActivity;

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

    .line 92
    iget-object p1, p0, Lcom/yanhua/femv2/activity/RongContactListActivity$1;->this$0:Lcom/yanhua/femv2/activity/RongContactListActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/RongContactListActivity;->access$000(Lcom/yanhua/femv2/activity/RongContactListActivity;)Lcom/yanhua/femv2/adapter/RongContactListAdapter;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/yanhua/femv2/adapter/RongContactListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/tech/ContactInfo;

    .line 93
    iget-object p2, p0, Lcom/yanhua/femv2/activity/RongContactListActivity$1;->this$0:Lcom/yanhua/femv2/activity/RongContactListActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/RongContactListActivity;->access$100(Lcom/yanhua/femv2/activity/RongContactListActivity;)I

    move-result p2

    const/4 p3, 0x1

    if-ne p3, p2, :cond_3

    .line 94
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/ContactInfo;->getId()I

    move-result p2

    if-eqz p2, :cond_2

    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object p2

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->isLogin()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 95
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object p2

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/LoginInfo;->isUser()Z

    move-result p2

    if-nez p2, :cond_0

    .line 96
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/ContactInfo;->getId()I

    move-result p2

    const p4, 0x5f5e100

    if-eq p2, p4, :cond_2

    .line 97
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/ContactInfo;->getId()I

    move-result p2

    const p4, 0xbebc200

    if-ne p2, p4, :cond_0

    goto :goto_0

    .line 104
    :cond_0
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    .line 105
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/ContactInfo;->getId()I

    move-result p4

    invoke-static {p4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p4

    const-string p5, "select_id_key"

    invoke-virtual {p2, p5, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 106
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/ContactInfo;->getName()Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p4

    const-string p5, "select_name_key"

    invoke-virtual {p2, p5, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 107
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/ContactInfo;->getType()I

    move-result p4

    if-ne p3, p4, :cond_1

    const/4 p3, 0x0

    :cond_1
    const-string p4, "select_conversation_type_key"

    invoke-virtual {p2, p4, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 109
    iget-object p3, p0, Lcom/yanhua/femv2/activity/RongContactListActivity$1;->this$0:Lcom/yanhua/femv2/activity/RongContactListActivity;

    const/4 p4, -0x1

    invoke-virtual {p3, p4, p2}, Lcom/yanhua/femv2/activity/RongContactListActivity;->setResult(ILandroid/content/Intent;)V

    .line 110
    invoke-static {}, Lcom/yanhua/femv2/activity/RongContactListActivity;->access$200()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "name:"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/ContactInfo;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    iget-object p1, p0, Lcom/yanhua/femv2/activity/RongContactListActivity$1;->this$0:Lcom/yanhua/femv2/activity/RongContactListActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/RongContactListActivity;->finish()V

    goto :goto_1

    .line 99
    :cond_2
    :goto_0
    new-instance p2, Landroid/content/Intent;

    iget-object p4, p0, Lcom/yanhua/femv2/activity/RongContactListActivity$1;->this$0:Lcom/yanhua/femv2/activity/RongContactListActivity;

    const-class p5, Lcom/yanhua/femv2/activity/tech/GroupListActivity;

    invoke-direct {p2, p4, p5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p4, "activity_type_key"

    .line 100
    invoke-virtual {p2, p4, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 101
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/ContactInfo;->getId()I

    move-result p1

    const-string p3, "group_type_key"

    invoke-virtual {p2, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 102
    iget-object p1, p0, Lcom/yanhua/femv2/activity/RongContactListActivity$1;->this$0:Lcom/yanhua/femv2/activity/RongContactListActivity;

    const/16 p3, 0x64

    invoke-virtual {p1, p2, p3}, Lcom/yanhua/femv2/activity/RongContactListActivity;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_3
    :goto_1
    return-void
.end method

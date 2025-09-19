.class Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1$1;
.super Ljava/lang/Object;
.source "AuthorizationAddActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1;)V
    .locals 0

    .line 102
    iput-object p1, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 105
    iget-object v0, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1;->this$0:Lcom/yanhua/femv2/activity/AuthorizationAddActivity;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1;->this$0:Lcom/yanhua/femv2/activity/AuthorizationAddActivity;

    invoke-virtual {v1}, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f100243

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

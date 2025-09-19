.class Lcom/yanhua/femv2/activity/TestActivity$3;
.super Ljava/lang/Object;
.source "TestActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/TestActivity;->onSendButton(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/TestActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/TestActivity;)V
    .locals 0

    .line 231
    iput-object p1, p0, Lcom/yanhua/femv2/activity/TestActivity$3;->this$0:Lcom/yanhua/femv2/activity/TestActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 234
    iget-object v0, p0, Lcom/yanhua/femv2/activity/TestActivity$3;->this$0:Lcom/yanhua/femv2/activity/TestActivity;

    const-string v1, "test"

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/yanhua/femv2/activity/TestActivity;->access$200(Lcom/yanhua/femv2/activity/TestActivity;[BZ)V

    return-void
.end method

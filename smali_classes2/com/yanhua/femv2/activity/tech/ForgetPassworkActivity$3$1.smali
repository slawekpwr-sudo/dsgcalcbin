.class Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$1;
.super Ljava/lang/Object;
.source "ForgetPassworkActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;)V
    .locals 0

    .line 265
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$1;->this$1:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 268
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$1;->this$1:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$1;->this$1:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    const v2, 0x7f1000be

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->access$100(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;Ljava/lang/String;)V

    return-void
.end method

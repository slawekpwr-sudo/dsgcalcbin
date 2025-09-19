.class Lcom/yanhua/femv2/fragment/TechCircleFragment$5;
.super Ljava/lang/Object;
.source "TechCircleFragment.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/TechCircleFragment;->loadData()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/TechCircleFragment;

.field final synthetic val$info:Lcom/yanhua/femv2/model/tech/LoginInfo;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/TechCircleFragment;Lcom/yanhua/femv2/model/tech/LoginInfo;)V
    .locals 0

    .line 392
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$5;->this$0:Lcom/yanhua/femv2/fragment/TechCircleFragment;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$5;->val$info:Lcom/yanhua/femv2/model/tech/LoginInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 2

    .line 395
    check-cast p1, Lorg/json/JSONArray;

    .line 396
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$5;->this$0:Lcom/yanhua/femv2/fragment/TechCircleFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->access$800(Lcom/yanhua/femv2/fragment/TechCircleFragment;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 397
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$5;->this$0:Lcom/yanhua/femv2/fragment/TechCircleFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->access$800(Lcom/yanhua/femv2/fragment/TechCircleFragment;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 405
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$5;->this$0:Lcom/yanhua/femv2/fragment/TechCircleFragment;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$5;->val$info:Lcom/yanhua/femv2/model/tech/LoginInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v1

    invoke-static {v0, v1, p1}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->access$900(Lcom/yanhua/femv2/fragment/TechCircleFragment;ILorg/json/JSONArray;)V

    return-void
.end method

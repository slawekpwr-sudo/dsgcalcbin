.class Lcom/yanhua/femv2/activity/LearnDetailActivity$2;
.super Ljava/lang/Object;
.source "LearnDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/LearnDetailActivity;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/LearnDetailActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/LearnDetailActivity;)V
    .locals 0

    .line 161
    iput-object p1, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity$2;->this$0:Lcom/yanhua/femv2/activity/LearnDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 164
    iget-object p1, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity$2;->this$0:Lcom/yanhua/femv2/activity/LearnDetailActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->access$100(Lcom/yanhua/femv2/activity/LearnDetailActivity;)Landroid/webkit/WebView;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity$2;->this$0:Lcom/yanhua/femv2/activity/LearnDetailActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->access$000(Lcom/yanhua/femv2/activity/LearnDetailActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.class Lcom/yanhua/femv2/activity/ListVincodeActivity$2;
.super Ljava/lang/Object;
.source "ListVincodeActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/ListVincodeActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/ListVincodeActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/ListVincodeActivity;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ListVincodeActivity$2;->this$0:Lcom/yanhua/femv2/activity/ListVincodeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 64
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ListVincodeActivity$2;->this$0:Lcom/yanhua/femv2/activity/ListVincodeActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/ListVincodeActivity;->mUrl:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 65
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ListVincodeActivity$2;->this$0:Lcom/yanhua/femv2/activity/ListVincodeActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/ListVincodeActivity;->mUrl:Ljava/lang/String;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 66
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 67
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ListVincodeActivity$2;->this$0:Lcom/yanhua/femv2/activity/ListVincodeActivity;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/ListVincodeActivity;->startActivity(Landroid/content/Intent;)V

    :cond_0
    return-void
.end method

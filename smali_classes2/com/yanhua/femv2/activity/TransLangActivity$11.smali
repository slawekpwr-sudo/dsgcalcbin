.class Lcom/yanhua/femv2/activity/TransLangActivity$11;
.super Ljava/lang/Object;
.source "TransLangActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/TransLangActivity;->netConnected(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/TransLangActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/TransLangActivity;)V
    .locals 0

    .line 400
    iput-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity$11;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 403
    iget-object v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity$11;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$1300(Lcom/yanhua/femv2/activity/TransLangActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 404
    iget-object v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity$11;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$1300(Lcom/yanhua/femv2/activity/TransLangActivity;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_0
    return-void
.end method

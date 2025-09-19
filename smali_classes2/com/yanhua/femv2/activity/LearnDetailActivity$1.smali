.class Lcom/yanhua/femv2/activity/LearnDetailActivity$1;
.super Ljava/lang/Object;
.source "LearnDetailActivity.java"

# interfaces
.implements Lcn/sharesdk/framework/PlatformActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/LearnDetailActivity;->shareWebpager(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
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

    .line 131
    iput-object p1, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity$1;->this$0:Lcom/yanhua/femv2/activity/LearnDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Lcn/sharesdk/framework/Platform;I)V
    .locals 0

    .line 145
    iget-object p1, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity$1;->this$0:Lcom/yanhua/femv2/activity/LearnDetailActivity;

    const p2, 0x7f100439

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onComplete(Lcn/sharesdk/framework/Platform;ILjava/util/HashMap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/sharesdk/framework/Platform;",
            "I",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const/16 p1, 0x9

    if-eq p1, p2, :cond_0

    .line 135
    iget-object p1, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity$1;->this$0:Lcom/yanhua/femv2/activity/LearnDetailActivity;

    const p2, 0x7f10043d

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onError(Lcn/sharesdk/framework/Platform;ILjava/lang/Throwable;)V
    .locals 0

    .line 140
    iget-object p1, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity$1;->this$0:Lcom/yanhua/femv2/activity/LearnDetailActivity;

    const p2, 0x7f10043a

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

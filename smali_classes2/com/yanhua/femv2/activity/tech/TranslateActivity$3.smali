.class Lcom/yanhua/femv2/activity/tech/TranslateActivity$3;
.super Ljava/lang/Object;
.source "TranslateActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/TranslateActivity;->showSendImgDialog(Lcom/yanhua/femv2/model/tech/TranslateInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/TranslateActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/TranslateActivity;)V
    .locals 0

    .line 287
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/TranslateActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 290
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/TranslateActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->imgDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->cancel()V

    return-void
.end method

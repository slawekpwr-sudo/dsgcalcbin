.class Lcom/yanhua/femv2/activity/tech/TranslateActivity$5;
.super Ljava/lang/Object;
.source "TranslateActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/TranslateActivity;->showTip()V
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

    .line 381
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity$5;->this$0:Lcom/yanhua/femv2/activity/tech/TranslateActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 384
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity$5;->this$0:Lcom/yanhua/femv2/activity/tech/TranslateActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->tipDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 385
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity$5;->this$0:Lcom/yanhua/femv2/activity/tech/TranslateActivity;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->tipDialog:Landroid/app/Dialog;

    .line 386
    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->finish()V

    return-void
.end method

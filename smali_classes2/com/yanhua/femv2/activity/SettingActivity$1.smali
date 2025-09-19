.class Lcom/yanhua/femv2/activity/SettingActivity$1;
.super Ljava/lang/Object;
.source "SettingActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/SettingActivity;->onClickClearCache(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/SettingActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/SettingActivity;)V
    .locals 0

    .line 193
    iput-object p1, p0, Lcom/yanhua/femv2/activity/SettingActivity$1;->this$0:Lcom/yanhua/femv2/activity/SettingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 196
    invoke-static {}, Lcom/yanhua/femv2/activity/SettingActivity;->deleteCCDPWebFile()V

    .line 197
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SettingActivity$1;->this$0:Lcom/yanhua/femv2/activity/SettingActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SettingActivity;->clear_cache_ll:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/yanhua/femv2/activity/SettingActivity$1$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/SettingActivity$1$1;-><init>(Lcom/yanhua/femv2/activity/SettingActivity$1;)V

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/LinearLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

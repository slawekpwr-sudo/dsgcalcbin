.class Lcom/yanhua/femv2/activity/MainActivity$9$1$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/MainActivity$9$1;->dlgTapBtn(JII[Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/yanhua/femv2/activity/MainActivity$9$1;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/MainActivity$9$1;)V
    .locals 0

    .line 1420
    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$9$1$1;->this$2:Lcom/yanhua/femv2/activity/MainActivity$9$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1424
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$9$1$1;->this$2:Lcom/yanhua/femv2/activity/MainActivity$9$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/MainActivity$9$1;->this$1:Lcom/yanhua/femv2/activity/MainActivity$9;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/MainActivity$9;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/MainActivity;->checkAndUpdateRes()V

    return-void
.end method

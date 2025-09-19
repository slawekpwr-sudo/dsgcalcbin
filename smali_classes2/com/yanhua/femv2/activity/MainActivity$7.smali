.class Lcom/yanhua/femv2/activity/MainActivity$7;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/MainActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/MainActivity;)V
    .locals 0

    .line 844
    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$7;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 848
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$7;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/MainActivity;->checkAndUpdateRes()V

    return-void
.end method

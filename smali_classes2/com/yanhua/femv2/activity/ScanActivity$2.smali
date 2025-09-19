.class Lcom/yanhua/femv2/activity/ScanActivity$2;
.super Ljava/lang/Object;
.source "ScanActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/ScanActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/ScanActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/ScanActivity;)V
    .locals 0

    .line 65
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ScanActivity$2;->this$0:Lcom/yanhua/femv2/activity/ScanActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 68
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ScanActivity$2;->this$0:Lcom/yanhua/femv2/activity/ScanActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/ScanActivity;->finish()V

    return-void
.end method

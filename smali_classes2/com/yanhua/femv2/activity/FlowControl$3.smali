.class Lcom/yanhua/femv2/activity/FlowControl$3;
.super Ljava/lang/Object;
.source "FlowControl.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/FlowControl;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/FlowControl;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/FlowControl;)V
    .locals 0

    .line 258
    iput-object p1, p0, Lcom/yanhua/femv2/activity/FlowControl$3;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 261
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FlowControl$3;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/FlowControl;->finish()V

    return-void
.end method

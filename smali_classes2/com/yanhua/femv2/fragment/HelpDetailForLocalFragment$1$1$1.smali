.class Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1$1;
.super Ljava/lang/Object;
.source "HelpDetailForLocalFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;)V
    .locals 0

    .line 146
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1$1;->this$2:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 149
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1$1;->this$2:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->this$1:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;->this$0:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;

    invoke-virtual {v0}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->dismissProcessState()V

    .line 150
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1$1;->this$2:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->this$1:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;->this$0:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->access$300(Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;)Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1$1;->this$2:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;

    iget-object v1, v1, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->this$1:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;

    iget-object v1, v1, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;->this$0:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->access$000(Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;)Landroid/util/SparseArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;->resetData(Landroid/util/SparseArray;)V

    return-void
.end method

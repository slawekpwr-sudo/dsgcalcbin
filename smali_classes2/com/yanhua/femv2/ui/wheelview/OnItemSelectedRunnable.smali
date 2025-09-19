.class final Lcom/yanhua/femv2/ui/wheelview/OnItemSelectedRunnable;
.super Ljava/lang/Object;
.source "OnItemSelectedRunnable.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final loopView:Lcom/yanhua/femv2/ui/wheelview/LoopView;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/wheelview/LoopView;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lcom/yanhua/femv2/ui/wheelview/OnItemSelectedRunnable;->loopView:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 19
    iget-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/OnItemSelectedRunnable;->loopView:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    iget-object v0, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->onItemSelectedListener:Lcom/yanhua/femv2/ui/wheelview/OnItemSelectedListener;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/wheelview/OnItemSelectedRunnable;->loopView:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    invoke-virtual {v1}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->getSelectedItem()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/yanhua/femv2/ui/wheelview/OnItemSelectedListener;->onItemSelected(I)V

    return-void
.end method

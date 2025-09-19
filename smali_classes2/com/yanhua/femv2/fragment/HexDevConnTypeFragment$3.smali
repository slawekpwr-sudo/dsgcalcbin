.class Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$3;
.super Ljava/lang/Object;
.source "HexDevConnTypeFragment.java"

# interfaces
.implements Lcn/carbs/android/segmentcontrolview/library/SegmentControlView$OnSegmentChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->setSegmentEvent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;)V
    .locals 0

    .line 112
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$3;->this$0:Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSegmentChanged(I)V
    .locals 1

    .line 115
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$3;->this$0:Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->access$000(Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;)I

    move-result v0

    if-eq v0, p1, :cond_0

    .line 116
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$3;->this$0:Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->access$002(Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;I)I

    .line 117
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$3;->this$0:Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->access$100(Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;)Lcom/yanhua/femv2/xml/mode/PinConfig;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$3;->this$0:Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->access$000(Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/xml/mode/PinConfig;->setVoltageIntFlag(I)V

    .line 119
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$3;->this$0:Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->access$100(Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;)Lcom/yanhua/femv2/xml/mode/PinConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/xml/mode/PinConfig;->getHelpPathWithVolFlag()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->access$202(Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 120
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$3;->this$0:Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->access$300(Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;)V

    :cond_0
    return-void
.end method

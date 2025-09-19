.class Lcom/yanhua/femv2/fragment/HexMainFragment$3;
.super Ljava/lang/Object;
.source "HexMainFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/HexMainFragment;->doBackPress()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/HexMainFragment;)V
    .locals 0

    .line 493
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$3;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 496
    new-instance v0, Landroid/app/Instrumentation;

    invoke-direct {v0}, Landroid/app/Instrumentation;-><init>()V

    const/4 v1, 0x4

    .line 497
    invoke-virtual {v0, v1}, Landroid/app/Instrumentation;->sendKeyDownUpSync(I)V

    return-void
.end method

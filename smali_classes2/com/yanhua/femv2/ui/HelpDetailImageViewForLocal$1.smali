.class Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$1;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "HelpDetailImageViewForLocal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$1;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$1;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->scale(Landroid/view/ScaleGestureDetector;)V

    const/4 p1, 0x1

    return p1
.end method

.method public onScaleEnd(Landroid/view/ScaleGestureDetector;)V
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$1;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->scaleEnd(Landroid/view/ScaleGestureDetector;)V

    return-void
.end method

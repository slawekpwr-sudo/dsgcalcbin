.class Lcom/yanhua/femv2/ui/dlg/Input2Dlg$1;
.super Ljava/lang/Object;
.source "Input2Dlg.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/ui/dlg/Input2Dlg;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/dlg/Input2Dlg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/Input2Dlg;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/Input2Dlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 5

    .line 57
    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result v0

    new-array v0, v0, [C

    .line 58
    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result v1

    const/4 v2, 0x0

    invoke-interface {p1, v2, v1, v0, v2}, Landroid/text/Editable;->getChars(II[CI)V

    const/4 v1, 0x0

    .line 60
    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_1

    .line 61
    aget-char v3, v0, v2

    const/16 v4, 0x61

    if-lt v3, v4, :cond_0

    aget-char v3, v0, v2

    const/16 v4, 0x66

    if-gt v3, v4, :cond_0

    .line 62
    aget-char v1, v0, v2

    add-int/lit8 v1, v1, -0x20

    int-to-char v1, v1

    aput-char v1, v0, v2

    const/4 v1, 0x1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    if-eqz v1, :cond_2

    .line 67
    invoke-interface {p1}, Landroid/text/Editable;->clear()V

    .line 68
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([C)V

    invoke-interface {p1, v1}, Landroid/text/Editable;->append(Ljava/lang/CharSequence;)Landroid/text/Editable;

    :cond_2
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

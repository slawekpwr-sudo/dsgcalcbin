.class Lcom/yanhua/femv2/xml/ecu/ECUReader$1;
.super Ljava/lang/Object;
.source "ECUReader.java"

# interfaces
.implements Lcom/yanhua/femv2/xml/reader/LineReader$ILineReaderProcLine;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/xml/ecu/ECUReader;->ReadTxt(Ljava/lang/String;Lcom/yanhua/femv2/xml/ecu/ECUReader$IProcTxt;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$elementCount:I

.field final synthetic val$posGroup:I

.field final synthetic val$posPakid:I

.field final synthetic val$posPakpos:I

.field final synthetic val$posPid:I

.field final synthetic val$posSupid:I

.field final synthetic val$posType:I

.field final synthetic val$proc:Lcom/yanhua/femv2/xml/ecu/ECUReader$IProcTxt;


# direct methods
.method constructor <init>(ILcom/yanhua/femv2/xml/ecu/ECUReader$IProcTxt;IIIIII)V
    .locals 0

    .line 54
    iput p1, p0, Lcom/yanhua/femv2/xml/ecu/ECUReader$1;->val$elementCount:I

    iput-object p2, p0, Lcom/yanhua/femv2/xml/ecu/ECUReader$1;->val$proc:Lcom/yanhua/femv2/xml/ecu/ECUReader$IProcTxt;

    iput p3, p0, Lcom/yanhua/femv2/xml/ecu/ECUReader$1;->val$posPid:I

    iput p4, p0, Lcom/yanhua/femv2/xml/ecu/ECUReader$1;->val$posSupid:I

    iput p5, p0, Lcom/yanhua/femv2/xml/ecu/ECUReader$1;->val$posType:I

    iput p6, p0, Lcom/yanhua/femv2/xml/ecu/ECUReader$1;->val$posGroup:I

    iput p7, p0, Lcom/yanhua/femv2/xml/ecu/ECUReader$1;->val$posPakid:I

    iput p8, p0, Lcom/yanhua/femv2/xml/ecu/ECUReader$1;->val$posPakpos:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public process(ILjava/lang/String;)V
    .locals 9

    .line 58
    iget v0, p0, Lcom/yanhua/femv2/xml/ecu/ECUReader$1;->val$elementCount:I

    const-string v1, ","

    invoke-static {p2, v1, v0}, Lcom/yanhua/femv2/xml/reader/Spliter;->split(Ljava/lang/String;Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v2

    .line 59
    iget-object p2, p0, Lcom/yanhua/femv2/xml/ecu/ECUReader$1;->val$proc:Lcom/yanhua/femv2/xml/ecu/ECUReader$IProcTxt;

    if-eqz p2, :cond_0

    array-length v0, v2

    iget v1, p0, Lcom/yanhua/femv2/xml/ecu/ECUReader$1;->val$elementCount:I

    if-lt v0, v1, :cond_0

    .line 60
    iget v3, p0, Lcom/yanhua/femv2/xml/ecu/ECUReader$1;->val$posPid:I

    iget v4, p0, Lcom/yanhua/femv2/xml/ecu/ECUReader$1;->val$posSupid:I

    iget v5, p0, Lcom/yanhua/femv2/xml/ecu/ECUReader$1;->val$posType:I

    iget v6, p0, Lcom/yanhua/femv2/xml/ecu/ECUReader$1;->val$posGroup:I

    iget v7, p0, Lcom/yanhua/femv2/xml/ecu/ECUReader$1;->val$posPakid:I

    iget v8, p0, Lcom/yanhua/femv2/xml/ecu/ECUReader$1;->val$posPakpos:I

    invoke-static/range {v2 .. v8}, Lcom/yanhua/femv2/xml/ecu/ECUReader;->access$000([Ljava/lang/String;IIIIII)[Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, p1, v0}, Lcom/yanhua/femv2/xml/ecu/ECUReader$IProcTxt;->process(I[Ljava/lang/String;)V

    :cond_0
    return-void
.end method

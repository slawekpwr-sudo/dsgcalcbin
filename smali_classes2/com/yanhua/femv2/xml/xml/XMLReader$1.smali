.class Lcom/yanhua/femv2/xml/xml/XMLReader$1;
.super Ljava/lang/Object;
.source "XMLReader.java"

# interfaces
.implements Lcom/yanhua/femv2/xml/reader/LineReader$ILineReaderProcXml;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/xml/xml/XMLReader;->readXML(Ljava/lang/String;)Lcom/yanhua/femv2/xml/xml/XMLNode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/xml/xml/XMLReader;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/xml/xml/XMLReader;)V
    .locals 0

    .line 20
    iput-object p1, p0, Lcom/yanhua/femv2/xml/xml/XMLReader$1;->this$0:Lcom/yanhua/femv2/xml/xml/XMLReader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public process(Ljava/lang/String;Lcom/yanhua/femv2/xml/xml/XMLNode;)Lcom/yanhua/femv2/xml/xml/XMLNode;
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/yanhua/femv2/xml/xml/XMLReader$1;->this$0:Lcom/yanhua/femv2/xml/xml/XMLReader;

    invoke-static {v0, p1, p2}, Lcom/yanhua/femv2/xml/xml/XMLReader;->access$000(Lcom/yanhua/femv2/xml/xml/XMLReader;Ljava/lang/String;Lcom/yanhua/femv2/xml/xml/XMLNode;)Lcom/yanhua/femv2/xml/xml/XMLNode;

    move-result-object p1

    return-object p1
.end method

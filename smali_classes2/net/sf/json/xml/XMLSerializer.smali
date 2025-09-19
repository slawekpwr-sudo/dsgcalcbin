.class public Lnet/sf/json/xml/XMLSerializer;
.super Ljava/lang/Object;
.source "XMLSerializer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/sf/json/xml/XMLSerializer$XomSerializer;,
        Lnet/sf/json/xml/XMLSerializer$CustomElement;
    }
.end annotation


# static fields
.field private static final EMPTY_ARRAY:[Ljava/lang/String;

.field private static final JSON_PREFIX:Ljava/lang/String; = "json_"

.field static synthetic class$net$sf$json$xml$XMLSerializer:Ljava/lang/Class;

.field private static final log:Lorg/apache/commons/logging/Log;


# instance fields
.field private arrayName:Ljava/lang/String;

.field private elementName:Ljava/lang/String;

.field private expandableProperties:[Ljava/lang/String;

.field private forceTopLevelObject:Z

.field private namespaceLenient:Z

.field private namespacesPerElement:Ljava/util/Map;

.field private objectName:Ljava/lang/String;

.field private removeNamespacePrefixFromElements:Z

.field private rootName:Ljava/lang/String;

.field private rootNamespace:Ljava/util/Map;

.field private skipNamespaces:Z

.field private skipWhitespace:Z

.field private trimSpaces:Z

.field private typeHintsCompatibility:Z

.field private typeHintsEnabled:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    .line 82
    sput-object v0, Lnet/sf/json/xml/XMLSerializer;->EMPTY_ARRAY:[Ljava/lang/String;

    .line 84
    sget-object v0, Lnet/sf/json/xml/XMLSerializer;->class$net$sf$json$xml$XMLSerializer:Ljava/lang/Class;

    if-nez v0, :cond_0

    const-string v0, "net.sf.json.xml.XMLSerializer"

    invoke-static {v0}, Lnet/sf/json/xml/XMLSerializer;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lnet/sf/json/xml/XMLSerializer;->class$net$sf$json$xml$XMLSerializer:Ljava/lang/Class;

    :cond_0
    invoke-static {v0}, Lorg/apache/commons/logging/LogFactory;->getLog(Ljava/lang/Class;)Lorg/apache/commons/logging/Log;

    move-result-object v0

    sput-object v0, Lnet/sf/json/xml/XMLSerializer;->log:Lorg/apache/commons/logging/Log;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iput-object v0, p0, Lnet/sf/json/xml/XMLSerializer;->namespacesPerElement:Ljava/util/Map;

    .line 104
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iput-object v0, p0, Lnet/sf/json/xml/XMLSerializer;->rootNamespace:Ljava/util/Map;

    const-string v0, "o"

    .line 132
    invoke-virtual {p0, v0}, Lnet/sf/json/xml/XMLSerializer;->setObjectName(Ljava/lang/String;)V

    const-string v0, "a"

    .line 133
    invoke-virtual {p0, v0}, Lnet/sf/json/xml/XMLSerializer;->setArrayName(Ljava/lang/String;)V

    const-string v0, "e"

    .line 134
    invoke-virtual {p0, v0}, Lnet/sf/json/xml/XMLSerializer;->setElementName(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 135
    invoke-virtual {p0, v0}, Lnet/sf/json/xml/XMLSerializer;->setTypeHintsEnabled(Z)V

    .line 136
    invoke-virtual {p0, v0}, Lnet/sf/json/xml/XMLSerializer;->setTypeHintsCompatibility(Z)V

    const/4 v0, 0x0

    .line 137
    invoke-virtual {p0, v0}, Lnet/sf/json/xml/XMLSerializer;->setNamespaceLenient(Z)V

    .line 138
    invoke-virtual {p0, v0}, Lnet/sf/json/xml/XMLSerializer;->setSkipNamespaces(Z)V

    .line 139
    invoke-virtual {p0, v0}, Lnet/sf/json/xml/XMLSerializer;->setRemoveNamespacePrefixFromElements(Z)V

    .line 140
    invoke-virtual {p0, v0}, Lnet/sf/json/xml/XMLSerializer;->setTrimSpaces(Z)V

    .line 141
    sget-object v1, Lnet/sf/json/xml/XMLSerializer;->EMPTY_ARRAY:[Ljava/lang/String;

    invoke-virtual {p0, v1}, Lnet/sf/json/xml/XMLSerializer;->setExpandableProperties([Ljava/lang/String;)V

    .line 142
    invoke-virtual {p0, v0}, Lnet/sf/json/xml/XMLSerializer;->setSkipNamespaces(Z)V

    return-void
.end method

.method private addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 615
    invoke-virtual {p0}, Lnet/sf/json/xml/XMLSerializer;->isTypeHintsCompatibility()Z

    move-result v0

    if-nez v0, :cond_0

    .line 616
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "json_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method private addNameSpaceToElement(Lnu/xom/Element;)V
    .locals 4

    .line 623
    instance-of v0, p1, Lnet/sf/json/xml/XMLSerializer$CustomElement;

    if-eqz v0, :cond_0

    .line 624
    move-object v0, p1

    check-cast v0, Lnet/sf/json/xml/XMLSerializer$CustomElement;

    invoke-virtual {v0}, Lnet/sf/json/xml/XMLSerializer$CustomElement;->getQName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 626
    :cond_0
    invoke-virtual {p1}, Lnu/xom/Element;->getQualifiedName()Ljava/lang/String;

    move-result-object v0

    .line 628
    :goto_0
    iget-object v1, p0, Lnet/sf/json/xml/XMLSerializer;->namespacesPerElement:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    if-eqz v0, :cond_2

    .line 629
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    const/4 v1, 0x1

    .line 630
    invoke-virtual {p0, v1}, Lnet/sf/json/xml/XMLSerializer;->setNamespaceLenient(Z)V

    .line 631
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 632
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 633
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 634
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 635
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 636
    invoke-static {v2}, Lorg/apache/commons/lang/StringUtils;->isBlank(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 637
    invoke-virtual {p1, v1}, Lnu/xom/Element;->setNamespaceURI(Ljava/lang/String;)V

    goto :goto_1

    .line 639
    :cond_1
    invoke-virtual {p1, v2, v1}, Lnu/xom/Element;->addNamespaceDeclaration(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    return-void
.end method

.method private checkChildElements(Lnu/xom/Element;Z)Z
    .locals 7

    .line 646
    invoke-virtual {p1}, Lnu/xom/ParentNode;->getChildCount()I

    move-result v0

    .line 647
    invoke-virtual {p1}, Lnu/xom/Element;->getChildElements()Lnu/xom/Elements;

    move-result-object v1

    .line 648
    invoke-virtual {v1}, Lnu/xom/Elements;->size()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v0, v4, :cond_0

    .line 650
    invoke-virtual {p1, v3}, Lnu/xom/ParentNode;->getChild(I)Lnu/xom/Node;

    move-result-object v5

    instance-of v5, v5, Lnu/xom/Text;

    if-eqz v5, :cond_0

    return p2

    :cond_0
    if-ne v0, v2, :cond_4

    if-nez v2, :cond_1

    return v4

    :cond_1
    if-ne v2, v4, :cond_4

    .line 659
    iget-boolean p2, p0, Lnet/sf/json/xml/XMLSerializer;->skipWhitespace:Z

    if-nez p2, :cond_3

    invoke-virtual {p1, v3}, Lnu/xom/ParentNode;->getChild(I)Lnu/xom/Node;

    move-result-object p1

    instance-of p1, p1, Lnu/xom/Text;

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    return v3

    :cond_3
    :goto_0
    return v4

    :cond_4
    if-le v0, v2, :cond_6

    const/4 p2, 0x0

    :goto_1
    if-ge p2, v0, :cond_6

    .line 669
    invoke-virtual {p1, p2}, Lnu/xom/ParentNode;->getChild(I)Lnu/xom/Node;

    move-result-object v5

    .line 670
    instance-of v6, v5, Lnu/xom/Text;

    if-eqz v6, :cond_5

    .line 671
    check-cast v5, Lnu/xom/Text;

    .line 672
    invoke-virtual {v5}, Lnu/xom/Text;->getValue()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lorg/apache/commons/lang/StringUtils;->strip(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lorg/apache/commons/lang/StringUtils;->isNotBlank(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5

    iget-boolean v5, p0, Lnet/sf/json/xml/XMLSerializer;->skipWhitespace:Z

    if-nez v5, :cond_5

    return v3

    :cond_5
    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    .line 680
    :cond_6
    invoke-virtual {v1, v3}, Lnu/xom/Elements;->get(I)Lnu/xom/Element;

    move-result-object p1

    invoke-virtual {p1}, Lnu/xom/Element;->getQualifiedName()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    :goto_2
    if-ge p2, v2, :cond_8

    .line 683
    invoke-virtual {v1, p2}, Lnu/xom/Elements;->get(I)Lnu/xom/Element;

    move-result-object v0

    invoke-virtual {v0}, Lnu/xom/Element;->getQualifiedName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_7

    return v3

    :cond_7
    add-int/lit8 p2, p2, 0x1

    goto :goto_2

    :cond_8
    return v4
.end method

.method static synthetic class$(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1

    .line 84
    :try_start_0
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/NoClassDefFoundError;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NoClassDefFoundError;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private getClass(Lnu/xom/Element;)Ljava/lang/String;
    .locals 3

    const-string v0, "class"

    .line 693
    invoke-direct {p0, v0}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lnu/xom/Element;->getAttribute(Ljava/lang/String;)Lnu/xom/Attribute;

    move-result-object p1

    const-string v0, "array"

    const-string v1, "object"

    if-eqz p1, :cond_1

    .line 696
    invoke-virtual {p1}, Lnu/xom/Attribute;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 698
    invoke-virtual {v1, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_0

    move-object v0, v1

    goto :goto_0

    .line 700
    :cond_0
    invoke-virtual {v0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method private getType(Lnu/xom/Element;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 708
    invoke-direct {p0, p1, v0}, Lnet/sf/json/xml/XMLSerializer;->getType(Lnu/xom/Element;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getType(Lnu/xom/Element;Ljava/lang/String;)Ljava/lang/String;
    .locals 9

    const-string v0, "type"

    .line 712
    invoke-direct {p0, v0}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lnu/xom/Element;->getAttribute(Ljava/lang/String;)Lnu/xom/Attribute;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_7

    .line 715
    invoke-virtual {p1}, Lnu/xom/Attribute;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string p2, "boolean"

    .line 717
    invoke-virtual {p2, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v1

    const-string v2, "function"

    const-string v3, "string"

    const-string v4, "array"

    const-string v5, "object"

    const-string v6, "float"

    const-string v7, "integer"

    const-string v8, "number"

    if-nez v1, :cond_0

    goto :goto_0

    .line 719
    :cond_0
    invoke-virtual {v8, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p2

    if-nez p2, :cond_1

    move-object p2, v8

    goto :goto_0

    .line 721
    :cond_1
    invoke-virtual {v7, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p2

    if-nez p2, :cond_2

    move-object p2, v7

    goto :goto_0

    .line 723
    :cond_2
    invoke-virtual {v6, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p2

    if-nez p2, :cond_3

    move-object p2, v6

    goto :goto_0

    .line 725
    :cond_3
    invoke-virtual {v5, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p2

    if-nez p2, :cond_4

    move-object p2, v5

    goto :goto_0

    .line 727
    :cond_4
    invoke-virtual {v4, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p2

    if-nez p2, :cond_5

    move-object p2, v4

    goto :goto_0

    .line 729
    :cond_5
    invoke-virtual {v3, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p2

    if-nez p2, :cond_6

    move-object p2, v3

    goto :goto_0

    .line 731
    :cond_6
    invoke-virtual {v2, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_8

    move-object p2, v2

    goto :goto_0

    :cond_7
    if-eqz p2, :cond_8

    .line 736
    sget-object p1, Lnet/sf/json/xml/XMLSerializer;->log:Lorg/apache/commons/logging/Log;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "Using default type "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lorg/apache/commons/logging/Log;->info(Ljava/lang/Object;)V

    goto :goto_0

    :cond_8
    move-object p2, v0

    :goto_0
    return-object p2
.end method

.method private hasNamespaces(Lnu/xom/Element;)Z
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 745
    :goto_0
    invoke-virtual {p1}, Lnu/xom/Element;->getNamespaceDeclarationCount()I

    move-result v3

    if-ge v1, v3, :cond_1

    .line 746
    invoke-virtual {p1, v1}, Lnu/xom/Element;->getNamespacePrefix(I)Ljava/lang/String;

    move-result-object v3

    .line 747
    invoke-virtual {p1, v3}, Lnu/xom/Element;->getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 748
    invoke-static {v3}, Lorg/apache/commons/lang/StringUtils;->isBlank(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    if-lez v2, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method private isArray(Lnu/xom/Element;Z)Z
    .locals 5

    .line 758
    invoke-direct {p0, p1}, Lnet/sf/json/xml/XMLSerializer;->getClass(Lnu/xom/Element;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    const-string v3, "array"

    .line 759
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 761
    :cond_0
    invoke-virtual {p1}, Lnu/xom/Element;->getAttributeCount()I

    move-result v0

    if-nez v0, :cond_1

    .line 762
    invoke-direct {p0, p1, p2}, Lnet/sf/json/xml/XMLSerializer;->checkChildElements(Lnu/xom/Element;Z)Z

    move-result v1

    goto :goto_0

    .line 763
    :cond_1
    invoke-virtual {p1}, Lnu/xom/Element;->getAttributeCount()I

    move-result v0

    const-string v3, "type"

    const-string v4, "class"

    if-ne v0, v1, :cond_3

    invoke-direct {p0, v4}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lnu/xom/Element;->getAttribute(Ljava/lang/String;)Lnu/xom/Attribute;

    move-result-object v0

    if-nez v0, :cond_2

    invoke-direct {p0, v3}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lnu/xom/Element;->getAttribute(Ljava/lang/String;)Lnu/xom/Attribute;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 765
    :cond_2
    invoke-direct {p0, p1, p2}, Lnet/sf/json/xml/XMLSerializer;->checkChildElements(Lnu/xom/Element;Z)Z

    move-result v1

    goto :goto_0

    .line 766
    :cond_3
    invoke-virtual {p1}, Lnu/xom/Element;->getAttributeCount()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_4

    invoke-direct {p0, v4}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lnu/xom/Element;->getAttribute(Ljava/lang/String;)Lnu/xom/Attribute;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-direct {p0, v3}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lnu/xom/Element;->getAttribute(Ljava/lang/String;)Lnu/xom/Attribute;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 768
    invoke-direct {p0, p1, p2}, Lnet/sf/json/xml/XMLSerializer;->checkChildElements(Lnu/xom/Element;Z)Z

    move-result v1

    goto :goto_0

    :cond_4
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_6

    const/4 p2, 0x0

    .line 773
    :goto_1
    invoke-virtual {p1}, Lnu/xom/Element;->getNamespaceDeclarationCount()I

    move-result v0

    if-ge p2, v0, :cond_6

    .line 774
    invoke-virtual {p1, p2}, Lnu/xom/Element;->getNamespacePrefix(I)Ljava/lang/String;

    move-result-object v0

    .line 775
    invoke-virtual {p1, v0}, Lnu/xom/Element;->getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 776
    invoke-static {v0}, Lorg/apache/commons/lang/StringUtils;->isBlank(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    return v2

    :cond_5
    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    :cond_6
    return v1
.end method

.method private isFunction(Lnu/xom/Element;)Z
    .locals 4

    .line 786
    invoke-virtual {p1}, Lnu/xom/Element;->getAttributeCount()I

    move-result v0

    if-lez v0, :cond_2

    const-string v1, "type"

    .line 788
    invoke-direct {p0, v1}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lnu/xom/Element;->getAttribute(Ljava/lang/String;)Lnu/xom/Attribute;

    move-result-object v1

    const-string v2, "params"

    .line 789
    invoke-direct {p0, v2}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lnu/xom/Element;->getAttribute(Ljava/lang/String;)Lnu/xom/Attribute;

    move-result-object p1

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    if-eqz p1, :cond_0

    return v2

    :cond_0
    const/4 v3, 0x2

    if-ne v0, v3, :cond_2

    if-eqz p1, :cond_2

    if-eqz v1, :cond_2

    .line 793
    invoke-virtual {v1}, Lnu/xom/Attribute;->getValue()Ljava/lang/String;

    move-result-object p1

    const-string v0, "string"

    invoke-virtual {p1, v0}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {v1}, Lnu/xom/Attribute;->getValue()Ljava/lang/String;

    move-result-object p1

    const-string v0, "function"

    invoke-virtual {p1, v0}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_2

    :cond_1
    return v2

    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method private isNullObject(Lnu/xom/Element;)Z
    .locals 5

    .line 803
    invoke-virtual {p1}, Lnu/xom/ParentNode;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_4

    .line 804
    invoke-virtual {p1}, Lnu/xom/Element;->getAttributeCount()I

    move-result v0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const-string v0, "null"

    .line 806
    invoke-direct {p0, v0}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lnu/xom/Element;->getAttribute(Ljava/lang/String;)Lnu/xom/Attribute;

    move-result-object v0

    if-eqz v0, :cond_1

    return v1

    .line 808
    :cond_1
    invoke-virtual {p1}, Lnu/xom/Element;->getAttributeCount()I

    move-result v0

    const-string v2, "type"

    const-string v3, "class"

    if-ne v0, v1, :cond_3

    invoke-direct {p0, v3}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lnu/xom/Element;->getAttribute(Ljava/lang/String;)Lnu/xom/Attribute;

    move-result-object v0

    if-nez v0, :cond_2

    invoke-direct {p0, v2}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lnu/xom/Element;->getAttribute(Ljava/lang/String;)Lnu/xom/Attribute;

    move-result-object v0

    if-eqz v0, :cond_3

    :cond_2
    return v1

    .line 811
    :cond_3
    invoke-virtual {p1}, Lnu/xom/Element;->getAttributeCount()I

    move-result v0

    const/4 v4, 0x2

    if-ne v0, v4, :cond_4

    invoke-direct {p0, v3}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lnu/xom/Element;->getAttribute(Ljava/lang/String;)Lnu/xom/Attribute;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-direct {p0, v2}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lnu/xom/Element;->getAttribute(Ljava/lang/String;)Lnu/xom/Attribute;

    move-result-object v0

    if-eqz v0, :cond_4

    return v1

    .line 816
    :cond_4
    iget-boolean v0, p0, Lnet/sf/json/xml/XMLSerializer;->skipWhitespace:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    invoke-virtual {p1}, Lnu/xom/ParentNode;->getChildCount()I

    move-result v0

    if-ne v0, v1, :cond_5

    invoke-virtual {p1, v2}, Lnu/xom/ParentNode;->getChild(I)Lnu/xom/Node;

    move-result-object p1

    instance-of p1, p1, Lnu/xom/Text;

    if-eqz p1, :cond_5

    return v1

    :cond_5
    return v2
.end method

.method private isObject(Lnu/xom/Element;Z)Z
    .locals 5

    .line 824
    invoke-direct {p0, p1, p2}, Lnet/sf/json/xml/XMLSerializer;->isArray(Lnu/xom/Element;Z)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_9

    invoke-direct {p0, p1}, Lnet/sf/json/xml/XMLSerializer;->isFunction(Lnu/xom/Element;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 825
    invoke-direct {p0, p1}, Lnet/sf/json/xml/XMLSerializer;->hasNamespaces(Lnu/xom/Element;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v2

    .line 829
    :cond_0
    invoke-virtual {p1}, Lnu/xom/Element;->getAttributeCount()I

    move-result v0

    if-lez v0, :cond_7

    const-string v3, "null"

    .line 831
    invoke-direct {p0, v3}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Lnu/xom/Element;->getAttribute(Ljava/lang/String;)Lnu/xom/Attribute;

    move-result-object v3

    if-nez v3, :cond_1

    const/4 v3, 0x0

    goto :goto_0

    :cond_1
    const/4 v3, 0x1

    :goto_0
    const-string v4, "class"

    .line 832
    invoke-direct {p0, v4}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Lnu/xom/Element;->getAttribute(Ljava/lang/String;)Lnu/xom/Attribute;

    move-result-object v4

    if-nez v4, :cond_2

    const/4 v4, 0x0

    goto :goto_1

    :cond_2
    const/4 v4, 0x1

    :goto_1
    add-int/2addr v3, v4

    const-string v4, "type"

    .line 833
    invoke-direct {p0, v4}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Lnu/xom/Element;->getAttribute(Ljava/lang/String;)Lnu/xom/Attribute;

    move-result-object v4

    if-nez v4, :cond_3

    const/4 v4, 0x0

    goto :goto_2

    :cond_3
    const/4 v4, 0x1

    :goto_2
    add-int/2addr v3, v4

    if-eq v0, v2, :cond_6

    const/4 v4, 0x2

    if-eq v0, v4, :cond_5

    const/4 v4, 0x3

    if-eq v0, v4, :cond_4

    return v2

    :cond_4
    if-ge v3, v4, :cond_7

    return v2

    :cond_5
    if-ge v3, v4, :cond_7

    return v2

    :cond_6
    if-nez v3, :cond_7

    return v2

    .line 855
    :cond_7
    invoke-virtual {p1}, Lnu/xom/ParentNode;->getChildCount()I

    move-result v0

    if-ne v0, v2, :cond_8

    .line 856
    invoke-virtual {p1, v1}, Lnu/xom/ParentNode;->getChild(I)Lnu/xom/Node;

    move-result-object p1

    instance-of p1, p1, Lnu/xom/Text;

    if-eqz p1, :cond_8

    return p2

    :cond_8
    const/4 v1, 0x1

    :cond_9
    return v1
.end method

.method private newElement(Ljava/lang/String;)Lnu/xom/Element;
    .locals 2

    const/16 v0, 0x3a

    .line 866
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    .line 867
    iput-boolean v0, p0, Lnet/sf/json/xml/XMLSerializer;->namespaceLenient:Z

    .line 869
    :cond_0
    iget-boolean v0, p0, Lnet/sf/json/xml/XMLSerializer;->namespaceLenient:Z

    if-eqz v0, :cond_1

    new-instance v0, Lnet/sf/json/xml/XMLSerializer$CustomElement;

    invoke-direct {v0, p1}, Lnet/sf/json/xml/XMLSerializer$CustomElement;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    new-instance v0, Lnu/xom/Element;

    invoke-direct {v0, p1}, Lnu/xom/Element;-><init>(Ljava/lang/String;)V

    :goto_0
    return-object v0
.end method

.method private processArrayElement(Lnu/xom/Element;Ljava/lang/String;)Lnet/sf/json/JSON;
    .locals 5

    .line 873
    new-instance v0, Lnet/sf/json/JSONArray;

    invoke-direct {v0}, Lnet/sf/json/JSONArray;-><init>()V

    .line 875
    invoke-virtual {p1}, Lnu/xom/ParentNode;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 877
    invoke-virtual {p1, v2}, Lnu/xom/ParentNode;->getChild(I)Lnu/xom/Node;

    move-result-object v3

    .line 878
    instance-of v4, v3, Lnu/xom/Text;

    if-eqz v4, :cond_0

    .line 879
    check-cast v3, Lnu/xom/Text;

    .line 880
    invoke-virtual {v3}, Lnu/xom/Text;->getValue()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lorg/apache/commons/lang/StringUtils;->strip(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lorg/apache/commons/lang/StringUtils;->isNotBlank(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 881
    invoke-virtual {v3}, Lnu/xom/Text;->getValue()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lnet/sf/json/JSONArray;->element(Ljava/lang/String;)Lnet/sf/json/JSONArray;

    goto :goto_1

    .line 883
    :cond_0
    instance-of v4, v3, Lnu/xom/Element;

    if-eqz v4, :cond_1

    .line 884
    check-cast v3, Lnu/xom/Element;

    invoke-direct {p0, v0, v3, p2}, Lnet/sf/json/xml/XMLSerializer;->setValue(Lnet/sf/json/JSONArray;Lnu/xom/Element;Ljava/lang/String;)V

    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private processElement(Lnu/xom/Element;Ljava/lang/String;)Ljava/lang/Object;
    .locals 2

    .line 891
    invoke-direct {p0, p1}, Lnet/sf/json/xml/XMLSerializer;->isNullObject(Lnu/xom/Element;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 892
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 v0, 0x0

    .line 893
    invoke-direct {p0, p1, v0}, Lnet/sf/json/xml/XMLSerializer;->isArray(Lnu/xom/Element;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 894
    invoke-direct {p0, p1, p2}, Lnet/sf/json/xml/XMLSerializer;->processArrayElement(Lnu/xom/Element;Ljava/lang/String;)Lnet/sf/json/JSON;

    move-result-object p1

    return-object p1

    .line 895
    :cond_1
    invoke-direct {p0, p1, v0}, Lnet/sf/json/xml/XMLSerializer;->isObject(Lnu/xom/Element;Z)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 896
    invoke-direct {p0, p1, p2}, Lnet/sf/json/xml/XMLSerializer;->processObjectElement(Lnu/xom/Element;Ljava/lang/String;)Lnet/sf/json/JSON;

    move-result-object p1

    return-object p1

    .line 898
    :cond_2
    invoke-virtual {p1}, Lnu/xom/Element;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lnet/sf/json/xml/XMLSerializer;->trimSpaceFromValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private processJSONArray(Lnet/sf/json/JSONArray;Lnu/xom/Element;[Ljava/lang/String;)Lnu/xom/Element;
    .locals 4

    .line 903
    invoke-virtual {p1}, Lnet/sf/json/JSONArray;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 905
    invoke-virtual {p1, v1}, Lnet/sf/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    .line 906
    invoke-direct {p0, v2, p2, v3, p3}, Lnet/sf/json/xml/XMLSerializer;->processJSONValue(Ljava/lang/Object;Lnu/xom/Element;Lnu/xom/Element;[Ljava/lang/String;)Lnu/xom/Element;

    move-result-object v2

    .line 907
    invoke-virtual {p2, v2}, Lnu/xom/ParentNode;->appendChild(Lnu/xom/Node;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object p2
.end method

.method private processJSONObject(Lnet/sf/json/JSONObject;Lnu/xom/Element;[Ljava/lang/String;Z)Lnu/xom/Element;
    .locals 10

    .line 914
    invoke-virtual {p1}, Lnet/sf/json/JSONObject;->isNullObject()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 915
    new-instance p1, Lnu/xom/Attribute;

    const-string p3, "null"

    invoke-direct {p0, p3}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const-string p4, "true"

    invoke-direct {p1, p3, p4}, Lnu/xom/Attribute;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Lnu/xom/Element;->addAttribute(Lnu/xom/Attribute;)V

    return-object p2

    .line 917
    :cond_0
    invoke-virtual {p1}, Lnet/sf/json/JSONObject;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    return-object p2

    :cond_1
    const/4 v0, 0x1

    if-eqz p4, :cond_3

    .line 922
    iget-object p4, p0, Lnet/sf/json/xml/XMLSerializer;->rootNamespace:Ljava/util/Map;

    invoke-interface {p4}, Ljava/util/Map;->isEmpty()Z

    move-result p4

    if-nez p4, :cond_3

    .line 923
    invoke-virtual {p0, v0}, Lnet/sf/json/xml/XMLSerializer;->setNamespaceLenient(Z)V

    .line 924
    iget-object p4, p0, Lnet/sf/json/xml/XMLSerializer;->rootNamespace:Ljava/util/Map;

    invoke-interface {p4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p4

    invoke-interface {p4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p4

    .line 925
    :goto_0
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 926
    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 927
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 928
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 929
    invoke-static {v2}, Lorg/apache/commons/lang/StringUtils;->isBlank(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 930
    invoke-virtual {p2, v1}, Lnu/xom/Element;->setNamespaceURI(Ljava/lang/String;)V

    goto :goto_0

    .line 932
    :cond_2
    invoke-virtual {p2, v2, v1}, Lnu/xom/Element;->addNamespaceDeclaration(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 938
    :cond_3
    invoke-direct {p0, p2}, Lnet/sf/json/xml/XMLSerializer;->addNameSpaceToElement(Lnu/xom/Element;)V

    .line 940
    invoke-virtual {p1}, Lnet/sf/json/JSONObject;->names()Lnet/sf/json/JSONArray;

    move-result-object p4

    invoke-virtual {p4}, Lnet/sf/json/JSONArray;->toArray()[Ljava/lang/Object;

    move-result-object p4

    .line 942
    invoke-static {p4}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 944
    :goto_1
    array-length v3, p4

    if-ge v2, v3, :cond_e

    .line 945
    aget-object v3, p4, v2

    check-cast v3, Ljava/lang/String;

    .line 946
    invoke-virtual {p1, v3}, Lnet/sf/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    const-string v5, "@xmlns"

    .line 947
    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 948
    invoke-virtual {p0, v0}, Lnet/sf/json/xml/XMLSerializer;->setNamespaceLenient(Z)V

    const/16 v5, 0x3a

    .line 949
    invoke-virtual {v3, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    const/4 v6, -0x1

    if-ne v5, v6, :cond_4

    .line 952
    invoke-virtual {p2}, Lnu/xom/Element;->getNamespaceURI()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/apache/commons/lang/StringUtils;->isBlank(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_d

    .line 953
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Lnu/xom/Element;->setNamespaceURI(Ljava/lang/String;)V

    goto/16 :goto_4

    :cond_4
    add-int/lit8 v5, v5, 0x1

    .line 956
    invoke-virtual {v3, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 957
    invoke-virtual {p2, v3}, Lnu/xom/Element;->getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lorg/apache/commons/lang/StringUtils;->isBlank(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_d

    .line 958
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v3, v4}, Lnu/xom/Element;->addNamespaceDeclaration(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_4

    :cond_5
    const-string v5, "@"

    .line 961
    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 962
    new-instance v5, Lnu/xom/Attribute;

    invoke-virtual {v3, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v5, v3, v4}, Lnu/xom/Attribute;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p2, v5}, Lnu/xom/Element;->addAttribute(Lnu/xom/Attribute;)V

    goto/16 :goto_4

    :cond_6
    const-string v5, "#text"

    .line 963
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 964
    instance-of v3, v4, Lnet/sf/json/JSONArray;

    if-eqz v3, :cond_7

    .line 965
    check-cast v4, Lnet/sf/json/JSONArray;

    const-string v3, ""

    invoke-virtual {v4, v3, v0}, Lnet/sf/json/JSONArray;->join(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Lnu/xom/Element;->appendChild(Ljava/lang/String;)V

    goto :goto_4

    .line 967
    :cond_7
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Lnu/xom/Element;->appendChild(Ljava/lang/String;)V

    goto :goto_4

    .line 969
    :cond_8
    instance-of v5, v4, Lnet/sf/json/JSONArray;

    if-eqz v5, :cond_c

    move-object v5, v4

    check-cast v5, Lnet/sf/json/JSONArray;

    invoke-virtual {v5}, Lnet/sf/json/JSONArray;->isExpandElements()Z

    move-result v6

    if-nez v6, :cond_9

    invoke-static {p3, v3}, Lorg/apache/commons/lang/ArrayUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_c

    .line 973
    :cond_9
    invoke-virtual {v5}, Lnet/sf/json/JSONArray;->size()I

    move-result v4

    const/4 v6, 0x0

    :goto_2
    if-ge v6, v4, :cond_d

    .line 975
    invoke-virtual {v5, v6}, Lnet/sf/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    .line 976
    invoke-direct {p0, v3}, Lnet/sf/json/xml/XMLSerializer;->newElement(Ljava/lang/String;)Lnu/xom/Element;

    move-result-object v8

    .line 977
    instance-of v9, v7, Lnet/sf/json/JSONObject;

    if-eqz v9, :cond_a

    .line 978
    check-cast v7, Lnet/sf/json/JSONObject;

    invoke-direct {p0, v7, p2, v8, p3}, Lnet/sf/json/xml/XMLSerializer;->processJSONValue(Ljava/lang/Object;Lnu/xom/Element;Lnu/xom/Element;[Ljava/lang/String;)Lnu/xom/Element;

    move-result-object v7

    goto :goto_3

    .line 980
    :cond_a
    instance-of v9, v7, Lnet/sf/json/JSONArray;

    if-eqz v9, :cond_b

    .line 981
    check-cast v7, Lnet/sf/json/JSONArray;

    invoke-direct {p0, v7, p2, v8, p3}, Lnet/sf/json/xml/XMLSerializer;->processJSONValue(Ljava/lang/Object;Lnu/xom/Element;Lnu/xom/Element;[Ljava/lang/String;)Lnu/xom/Element;

    move-result-object v7

    goto :goto_3

    .line 983
    :cond_b
    invoke-direct {p0, v7, p2, v8, p3}, Lnet/sf/json/xml/XMLSerializer;->processJSONValue(Ljava/lang/Object;Lnu/xom/Element;Lnu/xom/Element;[Ljava/lang/String;)Lnu/xom/Element;

    move-result-object v7

    .line 985
    :goto_3
    invoke-direct {p0, v7}, Lnet/sf/json/xml/XMLSerializer;->addNameSpaceToElement(Lnu/xom/Element;)V

    .line 986
    invoke-virtual {p2, v7}, Lnu/xom/ParentNode;->appendChild(Lnu/xom/Node;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 989
    :cond_c
    invoke-direct {p0, v3}, Lnet/sf/json/xml/XMLSerializer;->newElement(Ljava/lang/String;)Lnu/xom/Element;

    move-result-object v3

    .line 990
    invoke-direct {p0, v4, p2, v3, p3}, Lnet/sf/json/xml/XMLSerializer;->processJSONValue(Ljava/lang/Object;Lnu/xom/Element;Lnu/xom/Element;[Ljava/lang/String;)Lnu/xom/Element;

    move-result-object v3

    .line 991
    invoke-direct {p0, v3}, Lnet/sf/json/xml/XMLSerializer;->addNameSpaceToElement(Lnu/xom/Element;)V

    .line 992
    invoke-virtual {p2, v3}, Lnu/xom/ParentNode;->appendChild(Lnu/xom/Node;)V

    :cond_d
    :goto_4
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1

    :cond_e
    return-object p2
.end method

.method private processJSONValue(Ljava/lang/Object;Lnu/xom/Element;Lnu/xom/Element;[Ljava/lang/String;)Lnu/xom/Element;
    .locals 3

    if-nez p3, :cond_0

    .line 1001
    invoke-virtual {p0}, Lnet/sf/json/xml/XMLSerializer;->getElementName()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lnet/sf/json/xml/XMLSerializer;->newElement(Ljava/lang/String;)Lnu/xom/Element;

    move-result-object p3

    .line 1003
    :cond_0
    invoke-static {p1}, Lnet/sf/json/util/JSONUtils;->isBoolean(Ljava/lang/Object;)Z

    move-result p2

    const-string v0, "type"

    if-eqz p2, :cond_2

    .line 1004
    invoke-virtual {p0}, Lnet/sf/json/xml/XMLSerializer;->isTypeHintsEnabled()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 1005
    new-instance p2, Lnu/xom/Attribute;

    invoke-direct {p0, v0}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    const-string v0, "boolean"

    invoke-direct {p2, p4, v0}, Lnu/xom/Attribute;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Lnu/xom/Element;->addAttribute(Lnu/xom/Attribute;)V

    .line 1007
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Lnu/xom/Element;->appendChild(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 1008
    :cond_2
    invoke-static {p1}, Lnet/sf/json/util/JSONUtils;->isNumber(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    .line 1009
    invoke-virtual {p0}, Lnet/sf/json/xml/XMLSerializer;->isTypeHintsEnabled()Z

    move-result p2

    if-eqz p2, :cond_3

    .line 1010
    new-instance p2, Lnu/xom/Attribute;

    invoke-direct {p0, v0}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    const-string v0, "number"

    invoke-direct {p2, p4, v0}, Lnu/xom/Attribute;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Lnu/xom/Element;->addAttribute(Lnu/xom/Attribute;)V

    .line 1012
    :cond_3
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Lnu/xom/Element;->appendChild(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 1013
    :cond_4
    invoke-static {p1}, Lnet/sf/json/util/JSONUtils;->isFunction(Ljava/lang/Object;)Z

    move-result p2

    const/4 v1, 0x0

    if-eqz p2, :cond_7

    .line 1014
    instance-of p2, p1, Ljava/lang/String;

    if-eqz p2, :cond_5

    .line 1015
    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lnet/sf/json/JSONFunction;->parse(Ljava/lang/String;)Lnet/sf/json/JSONFunction;

    move-result-object p1

    .line 1017
    :cond_5
    check-cast p1, Lnet/sf/json/JSONFunction;

    .line 1018
    invoke-virtual {p0}, Lnet/sf/json/xml/XMLSerializer;->isTypeHintsEnabled()Z

    move-result p2

    if-eqz p2, :cond_6

    .line 1019
    new-instance p2, Lnu/xom/Attribute;

    invoke-direct {p0, v0}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    const-string v0, "function"

    invoke-direct {p2, p4, v0}, Lnu/xom/Attribute;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Lnu/xom/Element;->addAttribute(Lnu/xom/Attribute;)V

    .line 1021
    :cond_6
    invoke-virtual {p1}, Lnet/sf/json/JSONFunction;->getParams()[Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lorg/apache/commons/lang/ArrayUtils;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const/4 p4, 0x1

    .line 1022
    invoke-virtual {p2, p4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    .line 1023
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, p4

    invoke-virtual {p2, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    .line 1024
    new-instance p4, Lnu/xom/Attribute;

    const-string v0, "params"

    invoke-direct {p0, v0}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p4, v0, p2}, Lnu/xom/Attribute;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p3, p4}, Lnu/xom/Element;->addAttribute(Lnu/xom/Attribute;)V

    .line 1025
    new-instance p2, Lnu/xom/Text;

    new-instance p4, Ljava/lang/StringBuffer;

    invoke-direct {p4}, Ljava/lang/StringBuffer;-><init>()V

    const-string v0, "<![CDATA["

    invoke-virtual {p4, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Lnet/sf/json/JSONFunction;->getText()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, "]]>"

    invoke-virtual {p4, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lnu/xom/Text;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Lnu/xom/ParentNode;->appendChild(Lnu/xom/Node;)V

    goto/16 :goto_0

    .line 1026
    :cond_7
    invoke-static {p1}, Lnet/sf/json/util/JSONUtils;->isString(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_9

    .line 1027
    invoke-virtual {p0}, Lnet/sf/json/xml/XMLSerializer;->isTypeHintsEnabled()Z

    move-result p2

    if-eqz p2, :cond_8

    .line 1028
    new-instance p2, Lnu/xom/Attribute;

    invoke-direct {p0, v0}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    const-string v0, "string"

    invoke-direct {p2, p4, v0}, Lnu/xom/Attribute;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Lnu/xom/Element;->addAttribute(Lnu/xom/Attribute;)V

    .line 1030
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Lnu/xom/Element;->appendChild(Ljava/lang/String;)V

    goto :goto_0

    .line 1031
    :cond_9
    instance-of p2, p1, Lnet/sf/json/JSONArray;

    const-string v0, "class"

    if-eqz p2, :cond_b

    .line 1032
    invoke-virtual {p0}, Lnet/sf/json/xml/XMLSerializer;->isTypeHintsEnabled()Z

    move-result p2

    if-eqz p2, :cond_a

    .line 1033
    new-instance p2, Lnu/xom/Attribute;

    invoke-direct {p0, v0}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "array"

    invoke-direct {p2, v0, v1}, Lnu/xom/Attribute;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Lnu/xom/Element;->addAttribute(Lnu/xom/Attribute;)V

    .line 1035
    :cond_a
    check-cast p1, Lnet/sf/json/JSONArray;

    invoke-direct {p0, p1, p3, p4}, Lnet/sf/json/xml/XMLSerializer;->processJSONArray(Lnet/sf/json/JSONArray;Lnu/xom/Element;[Ljava/lang/String;)Lnu/xom/Element;

    move-result-object p3

    goto :goto_0

    .line 1036
    :cond_b
    instance-of p2, p1, Lnet/sf/json/JSONObject;

    const-string v2, "object"

    if-eqz p2, :cond_d

    .line 1037
    invoke-virtual {p0}, Lnet/sf/json/xml/XMLSerializer;->isTypeHintsEnabled()Z

    move-result p2

    if-eqz p2, :cond_c

    .line 1038
    new-instance p2, Lnu/xom/Attribute;

    invoke-direct {p0, v0}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0, v2}, Lnu/xom/Attribute;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Lnu/xom/Element;->addAttribute(Lnu/xom/Attribute;)V

    .line 1040
    :cond_c
    check-cast p1, Lnet/sf/json/JSONObject;

    invoke-direct {p0, p1, p3, p4, v1}, Lnet/sf/json/xml/XMLSerializer;->processJSONObject(Lnet/sf/json/JSONObject;Lnu/xom/Element;[Ljava/lang/String;Z)Lnu/xom/Element;

    move-result-object p3

    goto :goto_0

    .line 1041
    :cond_d
    invoke-static {p1}, Lnet/sf/json/util/JSONUtils;->isNull(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f

    .line 1042
    invoke-virtual {p0}, Lnet/sf/json/xml/XMLSerializer;->isTypeHintsEnabled()Z

    move-result p1

    if-eqz p1, :cond_e

    .line 1043
    new-instance p1, Lnu/xom/Attribute;

    invoke-direct {p0, v0}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2, v2}, Lnu/xom/Attribute;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Lnu/xom/Element;->addAttribute(Lnu/xom/Attribute;)V

    .line 1045
    :cond_e
    new-instance p1, Lnu/xom/Attribute;

    const-string p2, "null"

    invoke-direct {p0, p2}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string p4, "true"

    invoke-direct {p1, p2, p4}, Lnu/xom/Attribute;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Lnu/xom/Element;->addAttribute(Lnu/xom/Attribute;)V

    :cond_f
    :goto_0
    return-object p3
.end method

.method private processObjectElement(Lnu/xom/Element;Ljava/lang/String;)Lnet/sf/json/JSON;
    .locals 8

    .line 1051
    invoke-direct {p0, p1}, Lnet/sf/json/xml/XMLSerializer;->isNullObject(Lnu/xom/Element;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1052
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object p1

    return-object p1

    .line 1054
    :cond_0
    new-instance v0, Lnet/sf/json/JSONObject;

    invoke-direct {v0}, Lnet/sf/json/JSONObject;-><init>()V

    .line 1056
    iget-boolean v1, p0, Lnet/sf/json/xml/XMLSerializer;->skipNamespaces:Z

    const/4 v2, 0x0

    if-nez v1, :cond_3

    const/4 v1, 0x0

    .line 1057
    :goto_0
    invoke-virtual {p1}, Lnu/xom/Element;->getNamespaceDeclarationCount()I

    move-result v3

    if-ge v1, v3, :cond_3

    .line 1058
    invoke-virtual {p1, v1}, Lnu/xom/Element;->getNamespacePrefix(I)Ljava/lang/String;

    move-result-object v3

    .line 1059
    invoke-virtual {p1, v3}, Lnu/xom/Element;->getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1060
    invoke-static {v4}, Lorg/apache/commons/lang/StringUtils;->isBlank(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_1

    .line 1063
    :cond_1
    invoke-static {v3}, Lorg/apache/commons/lang/StringUtils;->isBlank(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 1064
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    const-string v6, ":"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1066
    :cond_2
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    const-string v6, "@xmlns"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v4}, Lnet/sf/json/xml/XMLSerializer;->trimSpaceFromValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v0, v3, v4}, Lnet/sf/json/xml/XMLSerializer;->setOrAccumulate(Lnet/sf/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1071
    :cond_3
    invoke-virtual {p1}, Lnu/xom/Element;->getAttributeCount()I

    move-result v1

    const/4 v3, 0x0

    :goto_2
    if-ge v3, v1, :cond_6

    .line 1073
    invoke-virtual {p1, v3}, Lnu/xom/Element;->getAttribute(I)Lnu/xom/Attribute;

    move-result-object v4

    .line 1074
    invoke-virtual {v4}, Lnu/xom/Attribute;->getQualifiedName()Ljava/lang/String;

    move-result-object v5

    .line 1075
    invoke-virtual {p0}, Lnet/sf/json/xml/XMLSerializer;->isTypeHintsEnabled()Z

    move-result v6

    if-eqz v6, :cond_4

    const-string v6, "class"

    invoke-direct {p0, v6}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v6

    if-eqz v6, :cond_5

    const-string v6, "type"

    invoke-direct {p0, v6}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v6

    if-nez v6, :cond_4

    goto :goto_3

    .line 1080
    :cond_4
    invoke-virtual {v4}, Lnu/xom/Attribute;->getValue()Ljava/lang/String;

    move-result-object v4

    .line 1081
    new-instance v6, Ljava/lang/StringBuffer;

    invoke-direct {v6}, Ljava/lang/StringBuffer;-><init>()V

    const-string v7, "@"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-direct {p0, v5}, Lnet/sf/json/xml/XMLSerializer;->removeNamespacePrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v4}, Lnet/sf/json/xml/XMLSerializer;->trimSpaceFromValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v0, v5, v4}, Lnet/sf/json/xml/XMLSerializer;->setOrAccumulate(Lnet/sf/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_5
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 1086
    :cond_6
    invoke-virtual {p1}, Lnu/xom/ParentNode;->getChildCount()I

    move-result v1

    :goto_4
    if-ge v2, v1, :cond_9

    .line 1088
    invoke-virtual {p1, v2}, Lnu/xom/ParentNode;->getChild(I)Lnu/xom/Node;

    move-result-object v3

    .line 1089
    instance-of v4, v3, Lnu/xom/Text;

    if-eqz v4, :cond_7

    .line 1090
    check-cast v3, Lnu/xom/Text;

    .line 1091
    invoke-virtual {v3}, Lnu/xom/Text;->getValue()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lorg/apache/commons/lang/StringUtils;->strip(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lorg/apache/commons/lang/StringUtils;->isNotBlank(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 1092
    invoke-virtual {v3}, Lnu/xom/Text;->getValue()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lnet/sf/json/xml/XMLSerializer;->trimSpaceFromValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "#text"

    invoke-direct {p0, v0, v4, v3}, Lnet/sf/json/xml/XMLSerializer;->setOrAccumulate(Lnet/sf/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_5

    .line 1094
    :cond_7
    instance-of v4, v3, Lnu/xom/Element;

    if-eqz v4, :cond_8

    .line 1095
    check-cast v3, Lnu/xom/Element;

    invoke-direct {p0, v0, v3, p2}, Lnet/sf/json/xml/XMLSerializer;->setValue(Lnet/sf/json/JSONObject;Lnu/xom/Element;Ljava/lang/String;)V

    :cond_8
    :goto_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_9
    return-object v0
.end method

.method private removeNamespacePrefix(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1103
    invoke-virtual {p0}, Lnet/sf/json/xml/XMLSerializer;->isRemoveNamespacePrefixFromElements()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x3a

    .line 1104
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 1105
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method private setOrAccumulate(Lnet/sf/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    .line 1111
    invoke-virtual {p1, p2}, Lnet/sf/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1112
    invoke-virtual {p1, p2, p3}, Lnet/sf/json/JSONObject;->accumulate(Ljava/lang/String;Ljava/lang/Object;)Lnet/sf/json/JSONObject;

    .line 1113
    invoke-virtual {p1, p2}, Lnet/sf/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 1114
    instance-of p2, p1, Lnet/sf/json/JSONArray;

    if-eqz p2, :cond_1

    .line 1115
    check-cast p1, Lnet/sf/json/JSONArray;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lnet/sf/json/JSONArray;->setExpandElements(Z)V

    goto :goto_0

    .line 1118
    :cond_0
    invoke-virtual {p1, p2, p3}, Lnet/sf/json/JSONObject;->element(Ljava/lang/String;Ljava/lang/Object;)Lnet/sf/json/JSONObject;

    :cond_1
    :goto_0
    return-void
.end method

.method private setValue(Lnet/sf/json/JSONArray;Lnu/xom/Element;Ljava/lang/String;)V
    .locals 8

    .line 1123
    invoke-direct {p0, p2}, Lnet/sf/json/xml/XMLSerializer;->getClass(Lnu/xom/Element;)Ljava/lang/String;

    move-result-object v0

    .line 1124
    invoke-direct {p0, p2}, Lnet/sf/json/xml/XMLSerializer;->getType(Lnu/xom/Element;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    move-object v1, p3

    .line 1127
    :cond_0
    invoke-direct {p0, p2}, Lnet/sf/json/xml/XMLSerializer;->hasNamespaces(Lnu/xom/Element;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    iget-boolean v2, p0, Lnet/sf/json/xml/XMLSerializer;->skipNamespaces:Z

    if-nez v2, :cond_1

    .line 1128
    invoke-direct {p0, p2, v1}, Lnet/sf/json/xml/XMLSerializer;->processElement(Lnu/xom/Element;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    invoke-direct {p0, v3, p2}, Lnet/sf/json/xml/XMLSerializer;->simplifyValue(Lnet/sf/json/JSONObject;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p2}, Lnet/sf/json/JSONArray;->element(Ljava/lang/Object;)Lnet/sf/json/JSONArray;

    return-void

    .line 1130
    :cond_1
    invoke-virtual {p2}, Lnu/xom/Element;->getAttributeCount()I

    move-result v2

    const-string v4, ","

    const-string v5, "params"

    if-lez v2, :cond_3

    .line 1131
    invoke-direct {p0, p2}, Lnet/sf/json/xml/XMLSerializer;->isFunction(Lnu/xom/Element;)Z

    move-result p3

    if-eqz p3, :cond_2

    .line 1132
    invoke-direct {p0, v5}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Lnu/xom/Element;->getAttribute(Ljava/lang/String;)Lnu/xom/Attribute;

    move-result-object p3

    .line 1134
    invoke-virtual {p2}, Lnu/xom/Element;->getValue()Ljava/lang/String;

    move-result-object p2

    .line 1135
    invoke-virtual {p3}, Lnu/xom/Attribute;->getValue()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3, v4}, Lorg/apache/commons/lang/StringUtils;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p3

    .line 1136
    new-instance v0, Lnet/sf/json/JSONFunction;

    invoke-direct {v0, p3, p2}, Lnet/sf/json/JSONFunction;-><init>([Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lnet/sf/json/JSONArray;->element(Ljava/lang/Object;)Lnet/sf/json/JSONArray;

    return-void

    .line 1139
    :cond_2
    invoke-direct {p0, p2, v1}, Lnet/sf/json/xml/XMLSerializer;->processElement(Lnu/xom/Element;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    invoke-direct {p0, v3, p2}, Lnet/sf/json/xml/XMLSerializer;->simplifyValue(Lnet/sf/json/JSONObject;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p2}, Lnet/sf/json/JSONArray;->element(Ljava/lang/Object;)Lnet/sf/json/JSONArray;

    return-void

    :cond_3
    const/4 v2, 0x1

    const/4 v6, 0x0

    if-eqz v0, :cond_5

    const-string v7, "array"

    .line 1146
    invoke-virtual {v0, v7}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v7

    if-nez v7, :cond_4

    .line 1147
    invoke-direct {p0, p2, v1}, Lnet/sf/json/xml/XMLSerializer;->processArrayElement(Lnu/xom/Element;Ljava/lang/String;)Lnet/sf/json/JSON;

    move-result-object v0

    invoke-virtual {p1, v0}, Lnet/sf/json/JSONArray;->element(Ljava/lang/Object;)Lnet/sf/json/JSONArray;

    goto :goto_0

    :cond_4
    const-string v7, "object"

    .line 1149
    invoke-virtual {v0, v7}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_5

    .line 1150
    invoke-direct {p0, p2, v1}, Lnet/sf/json/xml/XMLSerializer;->processObjectElement(Lnu/xom/Element;Ljava/lang/String;)Lnet/sf/json/JSON;

    move-result-object v0

    invoke-direct {p0, v3, v0}, Lnet/sf/json/xml/XMLSerializer;->simplifyValue(Lnet/sf/json/JSONObject;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Lnet/sf/json/JSONArray;->element(Ljava/lang/Object;)Lnet/sf/json/JSONArray;

    goto :goto_0

    :cond_5
    const/4 v2, 0x0

    :goto_0
    if-nez v2, :cond_f

    const-string v0, "boolean"

    .line 1155
    invoke-virtual {v1, v0}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_6

    .line 1156
    invoke-virtual {p2}, Lnu/xom/Element;->getValue()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {p1, p2}, Lnet/sf/json/JSONArray;->element(Ljava/lang/Object;)Lnet/sf/json/JSONArray;

    goto/16 :goto_1

    :cond_6
    const-string v0, "number"

    .line 1157
    invoke-virtual {v1, v0}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_7

    .line 1160
    :try_start_0
    invoke-virtual {p2}, Lnu/xom/Element;->getValue()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p1, p3}, Lnet/sf/json/JSONArray;->element(Ljava/lang/Object;)Lnet/sf/json/JSONArray;
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_1

    .line 1162
    :catch_0
    invoke-virtual {p2}, Lnu/xom/Element;->getValue()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object p2

    invoke-virtual {p1, p2}, Lnet/sf/json/JSONArray;->element(Ljava/lang/Object;)Lnet/sf/json/JSONArray;

    goto/16 :goto_1

    :cond_7
    const-string v0, "integer"

    .line 1164
    invoke-virtual {v1, v0}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_8

    .line 1165
    invoke-virtual {p2}, Lnu/xom/Element;->getValue()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lnet/sf/json/JSONArray;->element(Ljava/lang/Object;)Lnet/sf/json/JSONArray;

    goto/16 :goto_1

    :cond_8
    const-string v0, "float"

    .line 1166
    invoke-virtual {v1, v0}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_9

    .line 1167
    invoke-virtual {p2}, Lnu/xom/Element;->getValue()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object p2

    invoke-virtual {p1, p2}, Lnet/sf/json/JSONArray;->element(Ljava/lang/Object;)Lnet/sf/json/JSONArray;

    goto/16 :goto_1

    :cond_9
    const-string v0, "function"

    .line 1168
    invoke-virtual {v1, v0}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_b

    .line 1170
    invoke-virtual {p2}, Lnu/xom/Element;->getValue()Ljava/lang/String;

    move-result-object p3

    .line 1171
    invoke-direct {p0, v5}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lnu/xom/Element;->getAttribute(Ljava/lang/String;)Lnu/xom/Attribute;

    move-result-object p2

    if-eqz p2, :cond_a

    .line 1173
    invoke-virtual {p2}, Lnu/xom/Attribute;->getValue()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v4}, Lorg/apache/commons/lang/StringUtils;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 1175
    :cond_a
    new-instance p2, Lnet/sf/json/JSONFunction;

    invoke-direct {p2, v3, p3}, Lnet/sf/json/JSONFunction;-><init>([Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lnet/sf/json/JSONArray;->element(Ljava/lang/Object;)Lnet/sf/json/JSONArray;

    goto :goto_1

    :cond_b
    const-string v0, "string"

    .line 1176
    invoke-virtual {v1, v0}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_f

    .line 1178
    invoke-direct {p0, v5}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lnu/xom/Element;->getAttribute(Ljava/lang/String;)Lnu/xom/Attribute;

    move-result-object v0

    if-eqz v0, :cond_c

    .line 1181
    invoke-virtual {p2}, Lnu/xom/Element;->getValue()Ljava/lang/String;

    move-result-object p2

    .line 1182
    invoke-virtual {v0}, Lnu/xom/Attribute;->getValue()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3, v4}, Lorg/apache/commons/lang/StringUtils;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p3

    .line 1183
    new-instance v0, Lnet/sf/json/JSONFunction;

    invoke-direct {v0, p3, p2}, Lnet/sf/json/JSONFunction;-><init>([Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lnet/sf/json/JSONArray;->element(Ljava/lang/Object;)Lnet/sf/json/JSONArray;

    goto :goto_1

    .line 1185
    :cond_c
    invoke-direct {p0, p2, v6}, Lnet/sf/json/xml/XMLSerializer;->isArray(Lnu/xom/Element;Z)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1186
    invoke-direct {p0, p2, p3}, Lnet/sf/json/xml/XMLSerializer;->processArrayElement(Lnu/xom/Element;Ljava/lang/String;)Lnet/sf/json/JSON;

    move-result-object p2

    invoke-virtual {p1, p2}, Lnet/sf/json/JSONArray;->element(Ljava/lang/Object;)Lnet/sf/json/JSONArray;

    goto :goto_1

    .line 1187
    :cond_d
    invoke-direct {p0, p2, v6}, Lnet/sf/json/xml/XMLSerializer;->isObject(Lnu/xom/Element;Z)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 1188
    invoke-direct {p0, p2, p3}, Lnet/sf/json/xml/XMLSerializer;->processObjectElement(Lnu/xom/Element;Ljava/lang/String;)Lnet/sf/json/JSON;

    move-result-object p2

    invoke-direct {p0, v3, p2}, Lnet/sf/json/xml/XMLSerializer;->simplifyValue(Lnet/sf/json/JSONObject;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p2}, Lnet/sf/json/JSONArray;->element(Ljava/lang/Object;)Lnet/sf/json/JSONArray;

    goto :goto_1

    .line 1191
    :cond_e
    invoke-virtual {p2}, Lnu/xom/Element;->getValue()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lnet/sf/json/xml/XMLSerializer;->trimSpaceFromValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lnet/sf/json/JSONArray;->element(Ljava/lang/String;)Lnet/sf/json/JSONArray;

    :cond_f
    :goto_1
    return-void
.end method

.method private setValue(Lnet/sf/json/JSONObject;Lnu/xom/Element;Ljava/lang/String;)V
    .locals 8

    .line 1199
    invoke-direct {p0, p2}, Lnet/sf/json/xml/XMLSerializer;->getClass(Lnu/xom/Element;)Ljava/lang/String;

    move-result-object v0

    .line 1200
    invoke-direct {p0, p2}, Lnet/sf/json/xml/XMLSerializer;->getType(Lnu/xom/Element;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    move-object v1, p3

    .line 1205
    :cond_0
    invoke-virtual {p2}, Lnu/xom/Element;->getQualifiedName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lnet/sf/json/xml/XMLSerializer;->removeNamespacePrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1206
    invoke-direct {p0, p2}, Lnet/sf/json/xml/XMLSerializer;->hasNamespaces(Lnu/xom/Element;)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-boolean v3, p0, Lnet/sf/json/xml/XMLSerializer;->skipNamespaces:Z

    if-nez v3, :cond_1

    .line 1207
    invoke-direct {p0, p2, v1}, Lnet/sf/json/xml/XMLSerializer;->processElement(Lnu/xom/Element;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lnet/sf/json/xml/XMLSerializer;->simplifyValue(Lnet/sf/json/JSONObject;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-direct {p0, p1, v2, p2}, Lnet/sf/json/xml/XMLSerializer;->setOrAccumulate(Lnet/sf/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    .line 1210
    :cond_1
    invoke-virtual {p2}, Lnu/xom/Element;->getAttributeCount()I

    move-result v3

    const-string v4, ","

    const-string v5, "params"

    if-lez v3, :cond_2

    .line 1211
    invoke-direct {p0, p2}, Lnet/sf/json/xml/XMLSerializer;->isFunction(Lnu/xom/Element;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1212
    invoke-direct {p0, v5}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Lnu/xom/Element;->getAttribute(Ljava/lang/String;)Lnu/xom/Attribute;

    move-result-object p3

    .line 1213
    invoke-virtual {p2}, Lnu/xom/Element;->getValue()Ljava/lang/String;

    move-result-object p2

    .line 1214
    invoke-virtual {p3}, Lnu/xom/Attribute;->getValue()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3, v4}, Lorg/apache/commons/lang/StringUtils;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p3

    .line 1215
    new-instance v0, Lnet/sf/json/JSONFunction;

    invoke-direct {v0, p3, p2}, Lnet/sf/json/JSONFunction;-><init>([Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p1, v2, v0}, Lnet/sf/json/xml/XMLSerializer;->setOrAccumulate(Lnet/sf/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_2
    const/4 v3, 0x1

    const/4 v6, 0x0

    if-eqz v0, :cond_4

    const-string v7, "array"

    .line 1226
    invoke-virtual {v0, v7}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v7

    if-nez v7, :cond_3

    .line 1227
    invoke-direct {p0, p2, v1}, Lnet/sf/json/xml/XMLSerializer;->processArrayElement(Lnu/xom/Element;Ljava/lang/String;)Lnet/sf/json/JSON;

    move-result-object v0

    invoke-direct {p0, p1, v2, v0}, Lnet/sf/json/xml/XMLSerializer;->setOrAccumulate(Lnet/sf/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    :cond_3
    const-string v7, "object"

    .line 1229
    invoke-virtual {v0, v7}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_4

    .line 1230
    invoke-direct {p0, p2, v1}, Lnet/sf/json/xml/XMLSerializer;->processObjectElement(Lnu/xom/Element;Ljava/lang/String;)Lnet/sf/json/JSON;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lnet/sf/json/xml/XMLSerializer;->simplifyValue(Lnet/sf/json/JSONObject;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-direct {p0, p1, v2, v0}, Lnet/sf/json/xml/XMLSerializer;->setOrAccumulate(Lnet/sf/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    :cond_4
    const/4 v3, 0x0

    :goto_0
    if-nez v3, :cond_e

    const-string v0, "boolean"

    .line 1236
    invoke-virtual {v1, v0}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_5

    .line 1237
    invoke-virtual {p2}, Lnu/xom/Element;->getValue()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p2

    invoke-direct {p0, p1, v2, p2}, Lnet/sf/json/xml/XMLSerializer;->setOrAccumulate(Lnet/sf/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    goto/16 :goto_1

    :cond_5
    const-string v0, "number"

    .line 1238
    invoke-virtual {v1, v0}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_6

    .line 1241
    :try_start_0
    invoke-virtual {p2}, Lnu/xom/Element;->getValue()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p3

    invoke-direct {p0, p1, v2, p3}, Lnet/sf/json/xml/XMLSerializer;->setOrAccumulate(Lnet/sf/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_1

    .line 1243
    :catch_0
    invoke-virtual {p2}, Lnu/xom/Element;->getValue()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object p2

    invoke-direct {p0, p1, v2, p2}, Lnet/sf/json/xml/XMLSerializer;->setOrAccumulate(Lnet/sf/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    goto/16 :goto_1

    :cond_6
    const-string v0, "integer"

    .line 1245
    invoke-virtual {v1, v0}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_7

    .line 1246
    invoke-virtual {p2}, Lnu/xom/Element;->getValue()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p2

    invoke-direct {p0, p1, v2, p2}, Lnet/sf/json/xml/XMLSerializer;->setOrAccumulate(Lnet/sf/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    goto/16 :goto_1

    :cond_7
    const-string v0, "float"

    .line 1247
    invoke-virtual {v1, v0}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_8

    .line 1248
    invoke-virtual {p2}, Lnu/xom/Element;->getValue()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object p2

    invoke-direct {p0, p1, v2, p2}, Lnet/sf/json/xml/XMLSerializer;->setOrAccumulate(Lnet/sf/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    goto/16 :goto_1

    :cond_8
    const-string v0, "function"

    .line 1249
    invoke-virtual {v1, v0}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_a

    const/4 p3, 0x0

    .line 1251
    invoke-virtual {p2}, Lnu/xom/Element;->getValue()Ljava/lang/String;

    move-result-object v0

    .line 1252
    invoke-direct {p0, v5}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lnu/xom/Element;->getAttribute(Ljava/lang/String;)Lnu/xom/Attribute;

    move-result-object p2

    if-eqz p2, :cond_9

    .line 1254
    invoke-virtual {p2}, Lnu/xom/Attribute;->getValue()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v4}, Lorg/apache/commons/lang/StringUtils;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p3

    .line 1256
    :cond_9
    new-instance p2, Lnet/sf/json/JSONFunction;

    invoke-direct {p2, p3, v0}, Lnet/sf/json/JSONFunction;-><init>([Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p1, v2, p2}, Lnet/sf/json/xml/XMLSerializer;->setOrAccumulate(Lnet/sf/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_1

    :cond_a
    const-string v0, "string"

    .line 1257
    invoke-virtual {v1, v0}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_e

    .line 1259
    invoke-direct {p0, v5}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lnu/xom/Element;->getAttribute(Ljava/lang/String;)Lnu/xom/Attribute;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 1262
    invoke-virtual {p2}, Lnu/xom/Element;->getValue()Ljava/lang/String;

    move-result-object p2

    .line 1263
    invoke-virtual {v0}, Lnu/xom/Attribute;->getValue()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3, v4}, Lorg/apache/commons/lang/StringUtils;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p3

    .line 1264
    new-instance v0, Lnet/sf/json/JSONFunction;

    invoke-direct {v0, p3, p2}, Lnet/sf/json/JSONFunction;-><init>([Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p1, v2, v0}, Lnet/sf/json/xml/XMLSerializer;->setOrAccumulate(Lnet/sf/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_1

    .line 1266
    :cond_b
    invoke-direct {p0, p2, v6}, Lnet/sf/json/xml/XMLSerializer;->isArray(Lnu/xom/Element;Z)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 1267
    invoke-direct {p0, p2, p3}, Lnet/sf/json/xml/XMLSerializer;->processArrayElement(Lnu/xom/Element;Ljava/lang/String;)Lnet/sf/json/JSON;

    move-result-object p2

    invoke-direct {p0, p1, v2, p2}, Lnet/sf/json/xml/XMLSerializer;->setOrAccumulate(Lnet/sf/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_1

    .line 1268
    :cond_c
    invoke-direct {p0, p2, v6}, Lnet/sf/json/xml/XMLSerializer;->isObject(Lnu/xom/Element;Z)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1269
    invoke-direct {p0, p2, p3}, Lnet/sf/json/xml/XMLSerializer;->processObjectElement(Lnu/xom/Element;Ljava/lang/String;)Lnet/sf/json/JSON;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lnet/sf/json/xml/XMLSerializer;->simplifyValue(Lnet/sf/json/JSONObject;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-direct {p0, p1, v2, p2}, Lnet/sf/json/xml/XMLSerializer;->setOrAccumulate(Lnet/sf/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_1

    .line 1272
    :cond_d
    invoke-virtual {p2}, Lnu/xom/Element;->getValue()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lnet/sf/json/xml/XMLSerializer;->trimSpaceFromValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, v2, p2}, Lnet/sf/json/xml/XMLSerializer;->setOrAccumulate(Lnet/sf/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_e
    :goto_1
    return-void
.end method

.method private simplifyValue(Lnet/sf/json/JSONObject;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    .line 1280
    instance-of v0, p2, Lnet/sf/json/JSONObject;

    if-eqz v0, :cond_2

    .line 1281
    move-object v0, p2

    check-cast v0, Lnet/sf/json/JSONObject;

    if-eqz p1, :cond_1

    .line 1284
    invoke-virtual {p1}, Lnet/sf/json/JSONObject;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 1285
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1286
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 1287
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1288
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    const-string v3, "@xmlns"

    .line 1289
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v0, v2}, Lnet/sf/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1290
    invoke-virtual {v0, v2}, Lnet/sf/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    goto :goto_0

    .line 1294
    :cond_1
    invoke-virtual {v0}, Lnet/sf/json/JSONObject;->size()I

    move-result p1

    const/4 v1, 0x1

    if-ne p1, v1, :cond_2

    const-string p1, "#text"

    invoke-virtual {v0, p1}, Lnet/sf/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1295
    invoke-virtual {v0, p1}, Lnet/sf/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_2
    return-object p2
.end method

.method private trimSpaceFromValue(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1301
    invoke-virtual {p0}, Lnet/sf/json/xml/XMLSerializer;->isTrimSpaces()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1302
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method private writeDocument(Lnu/xom/Document;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1307
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    if-nez p2, :cond_0

    .line 1309
    :try_start_0
    new-instance p2, Lnet/sf/json/xml/XMLSerializer$XomSerializer;

    invoke-direct {p2, p0, v0}, Lnet/sf/json/xml/XMLSerializer$XomSerializer;-><init>(Lnet/sf/json/xml/XMLSerializer;Ljava/io/OutputStream;)V

    goto :goto_0

    :cond_0
    new-instance v1, Lnet/sf/json/xml/XMLSerializer$XomSerializer;

    invoke-direct {v1, p0, v0, p2}, Lnet/sf/json/xml/XMLSerializer$XomSerializer;-><init>(Lnet/sf/json/xml/XMLSerializer;Ljava/io/OutputStream;Ljava/lang/String;)V

    move-object p2, v1

    .line 1311
    :goto_0
    invoke-virtual {p2, p1}, Lnu/xom/Serializer;->write(Lnu/xom/Document;)V

    .line 1312
    invoke-virtual {p2}, Lnu/xom/Serializer;->getEncoding()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 1319
    :try_start_1
    invoke-virtual {v0, p1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_1} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 1321
    new-instance p2, Lnet/sf/json/JSONException;

    invoke-direct {p2, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :catch_1
    move-exception p1

    .line 1314
    new-instance p2, Lnet/sf/json/JSONException;

    invoke-direct {p2, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method


# virtual methods
.method public addNamespace(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 152
    invoke-virtual {p0, p1, p2, v0}, Lnet/sf/json/xml/XMLSerializer;->addNamespace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public addNamespace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 165
    invoke-static {p2}, Lorg/apache/commons/lang/StringUtils;->isBlank(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    const-string p1, ""

    .line 171
    :cond_1
    invoke-static {p3}, Lorg/apache/commons/lang/StringUtils;->isBlank(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 172
    iget-object p3, p0, Lnet/sf/json/xml/XMLSerializer;->rootNamespace:Ljava/util/Map;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p3, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 174
    :cond_2
    iget-object v0, p0, Lnet/sf/json/xml/XMLSerializer;->namespacesPerElement:Ljava/util/Map;

    invoke-interface {v0, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    if-nez v0, :cond_3

    .line 176
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    .line 177
    iget-object v1, p0, Lnet/sf/json/xml/XMLSerializer;->namespacesPerElement:Ljava/util/Map;

    invoke-interface {v1, p3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 179
    :cond_3
    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method public clearNamespaces()V
    .locals 1

    .line 187
    iget-object v0, p0, Lnet/sf/json/xml/XMLSerializer;->rootNamespace:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 188
    iget-object v0, p0, Lnet/sf/json/xml/XMLSerializer;->namespacesPerElement:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public clearNamespaces(Ljava/lang/String;)V
    .locals 1

    .line 199
    invoke-static {p1}, Lorg/apache/commons/lang/StringUtils;->isBlank(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 200
    iget-object p1, p0, Lnet/sf/json/xml/XMLSerializer;->rootNamespace:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    goto :goto_0

    .line 202
    :cond_0
    iget-object v0, p0, Lnet/sf/json/xml/XMLSerializer;->namespacesPerElement:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method public getArrayName()Ljava/lang/String;
    .locals 1

    .line 210
    iget-object v0, p0, Lnet/sf/json/xml/XMLSerializer;->arrayName:Ljava/lang/String;

    return-object v0
.end method

.method public getElementName()Ljava/lang/String;
    .locals 1

    .line 217
    iget-object v0, p0, Lnet/sf/json/xml/XMLSerializer;->elementName:Ljava/lang/String;

    return-object v0
.end method

.method public getExpandableProperties()[Ljava/lang/String;
    .locals 1

    .line 224
    iget-object v0, p0, Lnet/sf/json/xml/XMLSerializer;->expandableProperties:[Ljava/lang/String;

    return-object v0
.end method

.method public getObjectName()Ljava/lang/String;
    .locals 1

    .line 231
    iget-object v0, p0, Lnet/sf/json/xml/XMLSerializer;->objectName:Ljava/lang/String;

    return-object v0
.end method

.method public getRootName()Ljava/lang/String;
    .locals 1

    .line 238
    iget-object v0, p0, Lnet/sf/json/xml/XMLSerializer;->rootName:Ljava/lang/String;

    return-object v0
.end method

.method public isForceTopLevelObject()Z
    .locals 1

    .line 242
    iget-boolean v0, p0, Lnet/sf/json/xml/XMLSerializer;->forceTopLevelObject:Z

    return v0
.end method

.method public isNamespaceLenient()Z
    .locals 1

    .line 250
    iget-boolean v0, p0, Lnet/sf/json/xml/XMLSerializer;->namespaceLenient:Z

    return v0
.end method

.method public isRemoveNamespacePrefixFromElements()Z
    .locals 1

    .line 258
    iget-boolean v0, p0, Lnet/sf/json/xml/XMLSerializer;->removeNamespacePrefixFromElements:Z

    return v0
.end method

.method public isSkipNamespaces()Z
    .locals 1

    .line 266
    iget-boolean v0, p0, Lnet/sf/json/xml/XMLSerializer;->skipNamespaces:Z

    return v0
.end method

.method public isSkipWhitespace()Z
    .locals 1

    .line 273
    iget-boolean v0, p0, Lnet/sf/json/xml/XMLSerializer;->skipWhitespace:Z

    return v0
.end method

.method public isTrimSpaces()Z
    .locals 1

    .line 281
    iget-boolean v0, p0, Lnet/sf/json/xml/XMLSerializer;->trimSpaces:Z

    return v0
.end method

.method public isTypeHintsCompatibility()Z
    .locals 1

    .line 288
    iget-boolean v0, p0, Lnet/sf/json/xml/XMLSerializer;->typeHintsCompatibility:Z

    return v0
.end method

.method public isTypeHintsEnabled()Z
    .locals 1

    .line 295
    iget-boolean v0, p0, Lnet/sf/json/xml/XMLSerializer;->typeHintsEnabled:Z

    return v0
.end method

.method public read(Ljava/lang/String;)Lnet/sf/json/JSON;
    .locals 2

    .line 309
    :try_start_0
    new-instance v0, Lnu/xom/Builder;

    invoke-direct {v0}, Lnu/xom/Builder;-><init>()V

    new-instance v1, Ljava/io/StringReader;

    invoke-direct {v1, p1}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lnu/xom/Builder;->build(Ljava/io/Reader;)Lnu/xom/Document;

    move-result-object p1

    .line 310
    invoke-virtual {p1}, Lnu/xom/Document;->getRootElement()Lnu/xom/Element;

    move-result-object p1

    .line 311
    invoke-direct {p0, p1}, Lnet/sf/json/xml/XMLSerializer;->isNullObject(Lnu/xom/Element;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 312
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object p1

    return-object p1

    :cond_0
    const-string v0, "string"

    .line 314
    invoke-direct {p0, p1, v0}, Lnet/sf/json/xml/XMLSerializer;->getType(Lnu/xom/Element;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    .line 315
    invoke-direct {p0, p1, v1}, Lnet/sf/json/xml/XMLSerializer;->isArray(Lnu/xom/Element;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 316
    invoke-direct {p0, p1, v0}, Lnet/sf/json/xml/XMLSerializer;->processArrayElement(Lnu/xom/Element;Ljava/lang/String;)Lnet/sf/json/JSON;

    move-result-object v0

    .line 317
    iget-boolean v1, p0, Lnet/sf/json/xml/XMLSerializer;->forceTopLevelObject:Z

    if-eqz v1, :cond_2

    .line 318
    invoke-virtual {p1}, Lnu/xom/Element;->getQualifiedName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lnet/sf/json/xml/XMLSerializer;->removeNamespacePrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 319
    new-instance v1, Lnet/sf/json/JSONObject;

    invoke-direct {v1}, Lnet/sf/json/JSONObject;-><init>()V

    invoke-virtual {v1, p1, v0}, Lnet/sf/json/JSONObject;->element(Ljava/lang/String;Ljava/lang/Object;)Lnet/sf/json/JSONObject;

    move-result-object v0

    goto :goto_0

    .line 322
    :cond_1
    invoke-direct {p0, p1, v0}, Lnet/sf/json/xml/XMLSerializer;->processObjectElement(Lnu/xom/Element;Ljava/lang/String;)Lnet/sf/json/JSON;

    move-result-object v0

    .line 323
    iget-boolean v1, p0, Lnet/sf/json/xml/XMLSerializer;->forceTopLevelObject:Z

    if-eqz v1, :cond_2

    .line 324
    invoke-virtual {p1}, Lnu/xom/Element;->getQualifiedName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lnet/sf/json/xml/XMLSerializer;->removeNamespacePrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 325
    new-instance v1, Lnet/sf/json/JSONObject;

    invoke-direct {v1}, Lnet/sf/json/JSONObject;-><init>()V

    invoke-virtual {v1, p1, v0}, Lnet/sf/json/JSONObject;->element(Ljava/lang/String;Ljava/lang/Object;)Lnet/sf/json/JSONObject;

    move-result-object v0
    :try_end_0
    .catch Lnet/sf/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    :goto_0
    return-object v0

    :catch_0
    move-exception p1

    .line 331
    new-instance v0, Lnet/sf/json/JSONException;

    invoke-direct {v0, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :catch_1
    move-exception p1

    .line 329
    throw p1
.end method

.method public readFromFile(Ljava/io/File;)Lnet/sf/json/JSON;
    .locals 1

    if-eqz p1, :cond_2

    .line 348
    invoke-virtual {p1}, Ljava/io/File;->canRead()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 351
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    .line 355
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {p0, v0}, Lnet/sf/json/xml/XMLSerializer;->readFromStream(Ljava/io/InputStream;)Lnet/sf/json/JSON;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 357
    new-instance v0, Lnet/sf/json/JSONException;

    invoke-direct {v0, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 352
    :cond_0
    new-instance p1, Lnet/sf/json/JSONException;

    const-string v0, "File is a directory"

    invoke-direct {p1, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 349
    :cond_1
    new-instance p1, Lnet/sf/json/JSONException;

    const-string v0, "Can\'t read input file"

    invoke-direct {p1, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 346
    :cond_2
    new-instance p1, Lnet/sf/json/JSONException;

    const-string v0, "File is null"

    invoke-direct {p1, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public readFromFile(Ljava/lang/String;)Lnet/sf/json/JSON;
    .locals 1

    .line 370
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getContextClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/ClassLoader;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    invoke-virtual {p0, p1}, Lnet/sf/json/xml/XMLSerializer;->readFromStream(Ljava/io/InputStream;)Lnet/sf/json/JSON;

    move-result-object p1

    return-object p1
.end method

.method public readFromStream(Ljava/io/InputStream;)Lnet/sf/json/JSON;
    .locals 3

    .line 385
    :try_start_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 386
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-direct {v2, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 388
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 389
    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 391
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lnet/sf/json/xml/XMLSerializer;->read(Ljava/lang/String;)Lnet/sf/json/JSON;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 393
    new-instance v0, Lnet/sf/json/JSONException;

    invoke-direct {v0, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public removeNamespace(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 403
    invoke-virtual {p0, p1, v0}, Lnet/sf/json/xml/XMLSerializer;->removeNamespace(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public removeNamespace(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-nez p1, :cond_0

    const-string p1, ""

    .line 418
    :cond_0
    invoke-static {p2}, Lorg/apache/commons/lang/StringUtils;->isBlank(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 419
    iget-object p2, p0, Lnet/sf/json/xml/XMLSerializer;->rootNamespace:Ljava/util/Map;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 421
    :cond_1
    iget-object v0, p0, Lnet/sf/json/xml/XMLSerializer;->namespacesPerElement:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map;

    .line 422
    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method public setArrayName(Ljava/lang/String;)V
    .locals 1

    .line 431
    invoke-static {p1}, Lorg/apache/commons/lang/StringUtils;->isBlank(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "a"

    :cond_0
    iput-object p1, p0, Lnet/sf/json/xml/XMLSerializer;->arrayName:Ljava/lang/String;

    return-void
.end method

.method public setElementName(Ljava/lang/String;)V
    .locals 1

    .line 439
    invoke-static {p1}, Lorg/apache/commons/lang/StringUtils;->isBlank(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "e"

    :cond_0
    iput-object p1, p0, Lnet/sf/json/xml/XMLSerializer;->elementName:Ljava/lang/String;

    return-void
.end method

.method public setExpandableProperties([Ljava/lang/String;)V
    .locals 0

    if-nez p1, :cond_0

    .line 446
    sget-object p1, Lnet/sf/json/xml/XMLSerializer;->EMPTY_ARRAY:[Ljava/lang/String;

    :cond_0
    iput-object p1, p0, Lnet/sf/json/xml/XMLSerializer;->expandableProperties:[Ljava/lang/String;

    return-void
.end method

.method public setForceTopLevelObject(Z)V
    .locals 0

    .line 450
    iput-boolean p1, p0, Lnet/sf/json/xml/XMLSerializer;->forceTopLevelObject:Z

    return-void
.end method

.method public setNamespace(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 461
    invoke-virtual {p0, p1, p2, v0}, Lnet/sf/json/xml/XMLSerializer;->setNamespace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setNamespace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 474
    invoke-static {p2}, Lorg/apache/commons/lang/StringUtils;->isBlank(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    const-string p1, ""

    .line 480
    :cond_1
    invoke-static {p3}, Lorg/apache/commons/lang/StringUtils;->isBlank(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 481
    iget-object p3, p0, Lnet/sf/json/xml/XMLSerializer;->rootNamespace:Ljava/util/Map;

    invoke-interface {p3}, Ljava/util/Map;->clear()V

    .line 482
    iget-object p3, p0, Lnet/sf/json/xml/XMLSerializer;->rootNamespace:Ljava/util/Map;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p3, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 484
    :cond_2
    iget-object v0, p0, Lnet/sf/json/xml/XMLSerializer;->namespacesPerElement:Ljava/util/Map;

    invoke-interface {v0, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    if-nez v0, :cond_3

    .line 486
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    .line 487
    iget-object v1, p0, Lnet/sf/json/xml/XMLSerializer;->namespacesPerElement:Ljava/util/Map;

    invoke-interface {v1, p3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 489
    :cond_3
    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 490
    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method public setNamespaceLenient(Z)V
    .locals 0

    .line 498
    iput-boolean p1, p0, Lnet/sf/json/xml/XMLSerializer;->namespaceLenient:Z

    return-void
.end method

.method public setObjectName(Ljava/lang/String;)V
    .locals 1

    .line 506
    invoke-static {p1}, Lorg/apache/commons/lang/StringUtils;->isBlank(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "o"

    :cond_0
    iput-object p1, p0, Lnet/sf/json/xml/XMLSerializer;->objectName:Ljava/lang/String;

    return-void
.end method

.method public setRemoveNamespacePrefixFromElements(Z)V
    .locals 0

    .line 514
    iput-boolean p1, p0, Lnet/sf/json/xml/XMLSerializer;->removeNamespacePrefixFromElements:Z

    return-void
.end method

.method public setRootName(Ljava/lang/String;)V
    .locals 1

    .line 521
    invoke-static {p1}, Lorg/apache/commons/lang/StringUtils;->isBlank(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    :cond_0
    iput-object p1, p0, Lnet/sf/json/xml/XMLSerializer;->rootName:Ljava/lang/String;

    return-void
.end method

.method public setSkipNamespaces(Z)V
    .locals 0

    .line 529
    iput-boolean p1, p0, Lnet/sf/json/xml/XMLSerializer;->skipNamespaces:Z

    return-void
.end method

.method public setSkipWhitespace(Z)V
    .locals 0

    .line 536
    iput-boolean p1, p0, Lnet/sf/json/xml/XMLSerializer;->skipWhitespace:Z

    return-void
.end method

.method public setTrimSpaces(Z)V
    .locals 0

    .line 544
    iput-boolean p1, p0, Lnet/sf/json/xml/XMLSerializer;->trimSpaces:Z

    return-void
.end method

.method public setTypeHintsCompatibility(Z)V
    .locals 0

    .line 551
    iput-boolean p1, p0, Lnet/sf/json/xml/XMLSerializer;->typeHintsCompatibility:Z

    return-void
.end method

.method public setTypeHintsEnabled(Z)V
    .locals 0

    .line 558
    iput-boolean p1, p0, Lnet/sf/json/xml/XMLSerializer;->typeHintsEnabled:Z

    return-void
.end method

.method public write(Lnet/sf/json/JSON;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 570
    invoke-virtual {p0, p1, v0}, Lnet/sf/json/xml/XMLSerializer;->write(Lnet/sf/json/JSON;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public write(Lnet/sf/json/JSON;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 584
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object v0

    invoke-virtual {v0, p1}, Lnet/sf/json/JSONNull;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "true"

    const-string v2, "null"

    if-eqz v0, :cond_1

    .line 587
    invoke-virtual {p0}, Lnet/sf/json/xml/XMLSerializer;->getRootName()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lnet/sf/json/xml/XMLSerializer;->getObjectName()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lnet/sf/json/xml/XMLSerializer;->getRootName()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-direct {p0, p1}, Lnet/sf/json/xml/XMLSerializer;->newElement(Ljava/lang/String;)Lnu/xom/Element;

    move-result-object p1

    .line 588
    new-instance v0, Lnu/xom/Attribute;

    invoke-direct {p0, v2}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2, v1}, Lnu/xom/Attribute;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lnu/xom/Element;->addAttribute(Lnu/xom/Attribute;)V

    .line 589
    new-instance v0, Lnu/xom/Document;

    invoke-direct {v0, p1}, Lnu/xom/Document;-><init>(Lnu/xom/Element;)V

    .line 590
    invoke-direct {p0, v0, p2}, Lnet/sf/json/xml/XMLSerializer;->writeDocument(Lnu/xom/Document;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 591
    :cond_1
    instance-of v0, p1, Lnet/sf/json/JSONArray;

    if-eqz v0, :cond_3

    .line 592
    check-cast p1, Lnet/sf/json/JSONArray;

    .line 593
    invoke-virtual {p0}, Lnet/sf/json/xml/XMLSerializer;->getRootName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lnet/sf/json/xml/XMLSerializer;->getArrayName()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lnet/sf/json/xml/XMLSerializer;->getRootName()Ljava/lang/String;

    move-result-object v0

    :goto_1
    invoke-direct {p0, v0}, Lnet/sf/json/xml/XMLSerializer;->newElement(Ljava/lang/String;)Lnu/xom/Element;

    move-result-object v0

    iget-object v1, p0, Lnet/sf/json/xml/XMLSerializer;->expandableProperties:[Ljava/lang/String;

    invoke-direct {p0, p1, v0, v1}, Lnet/sf/json/xml/XMLSerializer;->processJSONArray(Lnet/sf/json/JSONArray;Lnu/xom/Element;[Ljava/lang/String;)Lnu/xom/Element;

    move-result-object p1

    .line 596
    new-instance v0, Lnu/xom/Document;

    invoke-direct {v0, p1}, Lnu/xom/Document;-><init>(Lnu/xom/Element;)V

    .line 597
    invoke-direct {p0, v0, p2}, Lnet/sf/json/xml/XMLSerializer;->writeDocument(Lnu/xom/Document;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 599
    :cond_3
    check-cast p1, Lnet/sf/json/JSONObject;

    .line 601
    invoke-virtual {p1}, Lnet/sf/json/JSONObject;->isNullObject()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 602
    invoke-virtual {p0}, Lnet/sf/json/xml/XMLSerializer;->getObjectName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lnet/sf/json/xml/XMLSerializer;->newElement(Ljava/lang/String;)Lnu/xom/Element;

    move-result-object p1

    .line 603
    new-instance v0, Lnu/xom/Attribute;

    invoke-direct {p0, v2}, Lnet/sf/json/xml/XMLSerializer;->addJsonPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2, v1}, Lnu/xom/Attribute;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lnu/xom/Element;->addAttribute(Lnu/xom/Attribute;)V

    goto :goto_3

    .line 605
    :cond_4
    invoke-virtual {p0}, Lnet/sf/json/xml/XMLSerializer;->getRootName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_5

    invoke-virtual {p0}, Lnet/sf/json/xml/XMLSerializer;->getObjectName()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_5
    invoke-virtual {p0}, Lnet/sf/json/xml/XMLSerializer;->getRootName()Ljava/lang/String;

    move-result-object v0

    :goto_2
    invoke-direct {p0, v0}, Lnet/sf/json/xml/XMLSerializer;->newElement(Ljava/lang/String;)Lnu/xom/Element;

    move-result-object v0

    iget-object v1, p0, Lnet/sf/json/xml/XMLSerializer;->expandableProperties:[Ljava/lang/String;

    const/4 v2, 0x1

    invoke-direct {p0, p1, v0, v1, v2}, Lnet/sf/json/xml/XMLSerializer;->processJSONObject(Lnet/sf/json/JSONObject;Lnu/xom/Element;[Ljava/lang/String;Z)Lnu/xom/Element;

    move-result-object p1

    .line 609
    :goto_3
    new-instance v0, Lnu/xom/Document;

    invoke-direct {v0, p1}, Lnu/xom/Document;-><init>(Lnu/xom/Element;)V

    .line 610
    invoke-direct {p0, v0, p2}, Lnet/sf/json/xml/XMLSerializer;->writeDocument(Lnu/xom/Document;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
